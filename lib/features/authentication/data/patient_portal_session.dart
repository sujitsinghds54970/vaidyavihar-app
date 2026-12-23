import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../../../core/errors/app_failure.dart';
import '../../../core/network/api_failure.dart';
import '../../../core/network/json_contract.dart';
import '../../../core/security/secure_token_store.dart';

abstract interface class PatientPortalTokenStore {
  Future<String?> read(String ownerScope);
  Future<void> write(String ownerScope, String token);
  Future<void> clear();
}

class SecurePatientPortalTokenStore implements PatientPortalTokenStore {
  SecurePatientPortalTokenStore({FlutterSecureStorage? storage})
    : _storage = storage ?? const FlutterSecureStorage();

  static const _key = 'patient_portal_session';
  final FlutterSecureStorage _storage;

  @override
  Future<String?> read(String ownerScope) async {
    final raw = await _storage.read(key: _key);
    if (raw == null) return null;
    try {
      final value = jsonDecode(raw);
      if (value is Map &&
          value['owner_scope'] == ownerScope &&
          value['token'] is String &&
          (value['token'] as String).isNotEmpty) {
        return value['token'] as String;
      }
    } on FormatException {
      return null;
    }
    return null;
  }

  @override
  Future<void> write(String ownerScope, String token) => _storage.write(
    key: _key,
    value: jsonEncode({'owner_scope': ownerScope, 'token': token}),
  );

  @override
  Future<void> clear() => _storage.delete(key: _key);
}

class PatientPortalSession {
  PatientPortalSession(this._dio, this._tokens, this._mobileTokens);

  final Dio _dio;
  final PatientPortalTokenStore _tokens;
  final SecureTokenStore _mobileTokens;

  Future<void> signIn({
    required String patientId,
    required String password,
    required String ownerScope,
  }) async {
    final mobileToken = await _mobileTokens.readAccessToken();
    if (mobileToken == null ||
        mobileToken.isEmpty ||
        await _mobileTokens.readOwnerScope() != ownerScope) {
      throw const AppFailure(
        code: 'authentication_required',
        message: 'Please sign in again to access reports.',
      );
    }
    try {
      final response = await _dio.post<Object?>(
        '/api/patient/login',
        data: {
          'mode': 'password',
          'patient_id': patientId,
          'password': password,
        },
        options: Options(followRedirects: false),
      );
      final json = requireJsonObject(response.data, 'patient portal session');
      if (await _mobileTokens.readAccessToken() != mobileToken ||
          await _mobileTokens.readOwnerScope() != ownerScope) {
        return;
      }
      await _tokens.write(
        _binding(ownerScope, mobileToken),
        requireJsonString(json, 'access_token'),
      );
    } on DioException catch (error) {
      throw mapDioFailure(error);
    }
  }

  Future<String> accessToken() async {
    final mobileToken = await _mobileTokens.readAccessToken();
    final scope = await _mobileTokens.readOwnerScope();
    final token =
        scope == null ||
            scope.isEmpty ||
            mobileToken == null ||
            mobileToken.isEmpty
        ? null
        : await _tokens.read(_binding(scope, mobileToken));
    if (mobileToken == null || mobileToken.isEmpty || token == null) {
      throw const AppFailure(
        code: 'authentication_required',
        message: 'Please sign in again to access reports.',
      );
    }
    return token;
  }

  String _binding(String ownerScope, String mobileToken) =>
      sha256.convert(utf8.encode('$ownerScope:$mobileToken')).toString();

  Future<void> clear() => _tokens.clear();
}
