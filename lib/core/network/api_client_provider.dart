import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../config/app_environment.dart';
import 'api_client.dart';

final apiClientProvider = Provider<ApiClient>((ref) {
  final baseUrl = AppEnvironment.apiBaseUrl;
  if (baseUrl.isEmpty) {
    throw StateError(
      'API_BASE_URL is not configured. Live API integration is not enabled.',
    );
  }

  return ApiClient(baseUrl: baseUrl);
});
