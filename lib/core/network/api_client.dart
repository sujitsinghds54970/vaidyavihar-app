import 'package:dio/dio.dart';

class ApiClient {
  ApiClient({
    required String baseUrl,
    bool allowInsecureLocalhost = false,
    Duration retryDelay = const Duration(milliseconds: 200),
  }) : dio = Dio(_optionsFor(baseUrl, allowInsecureLocalhost)) {
    dio.interceptors.add(
      SafeGetRetryInterceptor(dio: dio, retryDelay: retryDelay),
    );
  }

  final Dio dio;

  static BaseOptions _optionsFor(String baseUrl, bool allowInsecureLocalhost) {
    final uri = Uri.tryParse(baseUrl);
    final isLocalhost =
        uri?.host == 'localhost' ||
        uri?.host == '127.0.0.1' ||
        uri?.host == '::1';
    if (uri == null ||
        uri.host.isEmpty ||
        uri.userInfo.isNotEmpty ||
        (uri.scheme != 'https' &&
            !(allowInsecureLocalhost && isLocalhost && uri.scheme == 'http'))) {
      throw ArgumentError.value(
        baseUrl,
        'baseUrl',
        'A valid HTTPS API base URL is required. HTTP is allowed only for a '
            'development localhost URL.',
      );
    }

    return BaseOptions(
      baseUrl: uri.toString(),
      connectTimeout: const Duration(seconds: 10),
      sendTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 15),
      headers: const {'Accept': 'application/json'},
    );
  }
}

class SafeGetRetryInterceptor extends Interceptor {
  SafeGetRetryInterceptor({
    required this._dio,
    this.maxRetries = 2,
    this.retryDelay = const Duration(milliseconds: 200),
  });

  final Dio _dio;
  final int maxRetries;
  final Duration retryDelay;

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    final request = err.requestOptions;
    final method = request.method.toUpperCase();
    final retries = request.extra['safeGetRetryCount'] as int? ?? 0;
    final statusCode = err.response?.statusCode;
    final retryableFailure =
        err.type == DioExceptionType.connectionError ||
        statusCode == 502 ||
        statusCode == 503 ||
        statusCode == 504;

    if ((method != 'GET' && method != 'HEAD') ||
        !retryableFailure ||
        retries >= maxRetries ||
        request.cancelToken?.isCancelled == true) {
      handler.next(err);
      return;
    }

    if (retryDelay > Duration.zero) {
      await Future<void>.delayed(retryDelay * (retries + 1));
    }
    if (request.cancelToken?.isCancelled == true) {
      handler.next(err);
      return;
    }

    final retryOptions = request.copyWith(
      extra: {...request.extra, 'safeGetRetryCount': retries + 1},
    );
    try {
      handler.resolve(await _dio.fetch<dynamic>(retryOptions));
    } on DioException catch (retryError) {
      handler.next(retryError);
    }
  }
}
