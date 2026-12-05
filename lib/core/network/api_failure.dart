import 'package:dio/dio.dart';

import '../errors/app_failure.dart';

AppFailure mapDioFailure(DioException error) {
  final statusCode = error.response?.statusCode;
  if (error.type == DioExceptionType.cancel) {
    return const AppFailure(
      code: 'request_cancelled',
      message: 'The request was cancelled.',
    );
  }
  if (error.type == DioExceptionType.connectionTimeout ||
      error.type == DioExceptionType.receiveTimeout) {
    return const AppFailure(
      code: 'network_timeout',
      message: 'The service took too long to respond. Try again.',
    );
  }
  if (error.type == DioExceptionType.connectionError) {
    return const AppFailure(
      code: 'network_unavailable',
      message: 'The service is unavailable. Check your connection.',
    );
  }
  if (statusCode == 401 || statusCode == 403) {
    return const AppFailure(
      code: 'authentication_required',
      message: 'Your sign-in could not be verified. Please sign in again.',
    );
  }
  if (statusCode == 429) {
    return const AppFailure(
      code: 'rate_limited',
      message: 'Too many attempts. Wait a moment and try again.',
    );
  }
  if (statusCode == 410) {
    return const AppFailure(
      code: 'challenge_expired',
      message: 'This verification code has expired. Request a new code.',
    );
  }
  if (statusCode == 400 || statusCode == 422) {
    return const AppFailure(
      code: 'invalid_request',
      message: 'Check the information and try again.',
    );
  }
  if (statusCode != null && statusCode >= 500) {
    return const AppFailure(
      code: 'service_unavailable',
      message: 'The service is temporarily unavailable. Try again later.',
    );
  }
  return const AppFailure(
    code: 'request_failed',
    message: 'The request could not be completed.',
  );
}
