import 'package:dio/dio.dart';

import '../../../core/network/api_failure.dart';
import '../../../core/network/json_contract.dart';
import '../domain/session_tokens.dart';

abstract interface class AuthenticationRepository {
  Future<SessionTokens> signInWithPatientId({
    required String patientId,
    required String password,
  });

  Future<OtpChallenge> requestGuestOtp(String phoneNumber);

  Future<SessionTokens> verifyGuestOtp({
    required String challengeId,
    required String code,
  });

  Future<SessionTokens> refreshSession(String refreshToken);

  Future<void> revokeSession(String accessToken);
}

class ApiAuthenticationRepository implements AuthenticationRepository {
  ApiAuthenticationRepository(this._dio);

  final Dio _dio;

  @override
  Future<SessionTokens> signInWithPatientId({
    required String patientId,
    required String password,
  }) async {
    try {
      final response = await _dio.post<Object?>(
        '/api/v1/mobile/auth/patient/session',
        data: {'patientId': patientId, 'password': password},
      );
      return _parseTokens(response.data);
    } on DioException catch (error) {
      throw mapDioFailure(error);
    }
  }

  @override
  Future<OtpChallenge> requestGuestOtp(String phoneNumber) async {
    try {
      final response = await _dio.post<Object?>(
        '/api/v1/mobile/auth/guest/otp-challenges',
        data: {'phoneNumber': phoneNumber},
      );
      final json = requireJsonObject(response.data, 'otpChallenge');
      final expiresAt = DateTime.tryParse(requireJsonString(json, 'expiresAt'));
      if (expiresAt == null) {
        throw const JsonContractException(
          'expiresAt must be an ISO-8601 date.',
        );
      }
      return OtpChallenge(
        challengeId: requireJsonString(json, 'challengeId'),
        expiresAt: expiresAt,
      );
    } on DioException catch (error) {
      throw mapDioFailure(error);
    }
  }

  @override
  Future<SessionTokens> verifyGuestOtp({
    required String challengeId,
    required String code,
  }) async {
    try {
      final response = await _dio.post<Object?>(
        '/api/v1/mobile/auth/guest/otp-challenges/verify',
        data: {'challengeId': challengeId, 'code': code},
      );
      return _parseTokens(response.data);
    } on DioException catch (error) {
      throw mapDioFailure(error);
    }
  }

  @override
  Future<SessionTokens> refreshSession(String refreshToken) async {
    try {
      final response = await _dio.post<Object?>(
        '/api/v1/mobile/auth/sessions/refresh',
        data: {'refreshToken': refreshToken},
      );
      return _parseTokens(response.data);
    } on DioException catch (error) {
      throw mapDioFailure(error);
    }
  }

  @override
  Future<void> revokeSession(String accessToken) async {
    try {
      await _dio.post<void>(
        '/api/v1/mobile/auth/sessions/revoke',
        options: Options(headers: {'Authorization': 'Bearer $accessToken'}),
      );
    } on DioException catch (error) {
      throw mapDioFailure(error);
    }
  }

  SessionTokens _parseTokens(Object? value) {
    final json = requireJsonObject(value, 'session');
    return SessionTokens(
      accessToken: requireJsonString(json, 'accessToken'),
      refreshToken: requireJsonString(json, 'refreshToken'),
    );
  }
}

class LiveAuthenticationUnavailable implements Exception {
  const LiveAuthenticationUnavailable();

  @override
  String toString() =>
      'Live authentication is disabled until an approved API contract is configured.';
}

class DisabledAuthenticationRepository implements AuthenticationRepository {
  const DisabledAuthenticationRepository();

  @override
  Future<SessionTokens> signInWithPatientId({
    required String patientId,
    required String password,
  }) => throw const LiveAuthenticationUnavailable();

  @override
  Future<OtpChallenge> requestGuestOtp(String phoneNumber) =>
      throw const LiveAuthenticationUnavailable();

  @override
  Future<SessionTokens> verifyGuestOtp({
    required String challengeId,
    required String code,
  }) => throw const LiveAuthenticationUnavailable();

  @override
  Future<SessionTokens> refreshSession(String refreshToken) =>
      throw const LiveAuthenticationUnavailable();

  @override
  Future<void> revokeSession(String accessToken) =>
      throw const LiveAuthenticationUnavailable();
}
