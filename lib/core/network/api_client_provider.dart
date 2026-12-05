import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../config/app_environment.dart';
import 'api_client.dart';

final apiClientProvider = Provider<ApiClient>((ref) {
  final configuration = AppEnvironment.configuration;
  if (!configuration.liveApiEnabled) {
    throw StateError(
      'Live API access is disabled. Configure an approved mobile API '
      'contract explicitly before enabling it.',
    );
  }

  final uri = configuration.requireApiBaseUri();
  return ApiClient(
    baseUrl: uri.toString(),
    allowInsecureLocalhost:
        configuration.environment == AppEnvironment.development,
  );
});
