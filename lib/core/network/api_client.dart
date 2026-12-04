import 'package:dio/dio.dart';

class ApiClient {
  ApiClient({required String baseUrl}) : dio = Dio(_optionsFor(baseUrl));

  final Dio dio;

  static BaseOptions _optionsFor(String baseUrl) {
    final uri = Uri.tryParse(baseUrl);
    if (uri == null || uri.scheme != 'https' || uri.host.isEmpty) {
      throw ArgumentError.value(
        baseUrl,
        'baseUrl',
        'A valid HTTPS API base URL is required.',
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
