import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/config/app_environment.dart';
import '../../../core/network/api_client_provider.dart';
import '../../../core/network/api_failure.dart';
import '../../../core/errors/app_failure.dart';
import '../../../core/network/json_contract.dart';
import '../../../core/security/secure_token_store.dart';
import '../../authentication/data/authentication_providers.dart';
import '../../authentication/data/authentication_session.dart';
import '../domain/patient_profile.dart';

abstract interface class PatientRepository {
  Future<PatientProfile> getProfile({CancelToken? cancelToken});
}

class ApiPatientRepository implements PatientRepository {
  ApiPatientRepository(this._dio, this._tokenStore, this._session);

  final Dio _dio;
  final SecureTokenStore _tokenStore;
  final AuthenticationSession _session;

  @override
  Future<PatientProfile> getProfile({CancelToken? cancelToken}) async {
    final token = await _tokenStore.readAccessToken();
    if (token == null || token.isEmpty) {
      throw const AppFailure(
        code: 'authentication_required',
        message: 'Sign in to view your patient profile.',
      );
    }

    try {
      return await _getProfile(token, cancelToken);
    } on DioException catch (error) {
      if (error.response?.statusCode != 401) throw mapDioFailure(error);
    }

    try {
      final tokens = await _session.refresh();
      return await _getProfile(tokens.accessToken, cancelToken);
    } on DioException catch (error) {
      throw mapDioFailure(error);
    }
  }

  Future<PatientProfile> _getProfile(
    String token,
    CancelToken? cancelToken,
  ) async {
    final response = await _dio.get<Object?>(
      '/api/v1/mobile/patient/profile',
      cancelToken: cancelToken,
      options: Options(headers: {'Authorization': 'Bearer $token'}),
    );
    return PatientProfile.fromJson(
      requireJsonObject(response.data, 'patientProfile'),
    );
  }
}

class UnavailablePatientRepository implements PatientRepository {
  const UnavailablePatientRepository();

  @override
  Future<PatientProfile> getProfile({CancelToken? cancelToken}) async =>
      throw StateError(
        'Live patient access is disabled until an approved API contract is configured.',
      );
}

final patientRepositoryProvider = Provider<PatientRepository>((ref) {
  if (!AppEnvironment.liveApiEnabled) {
    return const UnavailablePatientRepository();
  }
  return ApiPatientRepository(
    ref.watch(apiClientProvider).dio,
    ref.watch(secureTokenStoreProvider),
    ref.watch(authenticationSessionProvider),
  );
});
