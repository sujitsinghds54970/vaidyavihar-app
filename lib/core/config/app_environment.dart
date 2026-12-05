enum AppEnvironment {
  development,
  staging,
  production;

  static const String _name = String.fromEnvironment(
    'APP_ENV',
    defaultValue: 'development',
  );
  static const String apiBaseUrl = String.fromEnvironment('API_BASE_URL');
  static const bool demoMode = bool.fromEnvironment(
    'DEMO_MODE',
    defaultValue: true,
  );
  static const String mobileApiContract = String.fromEnvironment(
    'MOBILE_API_CONTRACT',
    defaultValue: 'disabled',
  );

  static AppEnvironment get current => switch (_name) {
    'staging' => AppEnvironment.staging,
    'production' => AppEnvironment.production,
    'development' => AppEnvironment.development,
    _ => throw StateError('Unsupported APP_ENV value: $_name'),
  };

  static bool get liveApiEnabled => configuration.liveApiEnabled;

  static AppEnvironmentConfig get configuration => AppEnvironmentConfig(
    environment: current,
    demoMode: demoMode,
    apiBaseUrl: apiBaseUrl,
    mobileApiContract: mobileApiContract,
  );
}

class AppEnvironmentConfig {
  const AppEnvironmentConfig({
    required this.environment,
    required this.demoMode,
    required this.apiBaseUrl,
    required this.mobileApiContract,
  });

  final AppEnvironment environment;
  final bool demoMode;
  final String apiBaseUrl;
  final String mobileApiContract;

  bool get liveApiEnabled =>
      !demoMode &&
      mobileApiContract == 'approved_v1' &&
      _validatedApiBaseUri() != null;

  Uri requireApiBaseUri() {
    final uri = _validatedApiBaseUri();
    if (uri == null) {
      throw StateError(
        'Live API requires DEMO_MODE=false, MOBILE_API_CONTRACT=approved_v1, '
        'and a valid API_BASE_URL.',
      );
    }
    return uri;
  }

  Uri? _validatedApiBaseUri() {
    if (demoMode || mobileApiContract != 'approved_v1') return null;
    final uri = Uri.tryParse(apiBaseUrl);
    if (uri == null || uri.host.isEmpty || uri.userInfo.isNotEmpty) return null;

    final isLocalDevelopmentHost =
        environment == AppEnvironment.development &&
        (uri.host == 'localhost' ||
            uri.host == '127.0.0.1' ||
            uri.host == '::1');
    if (uri.scheme != 'https' &&
        !(isLocalDevelopmentHost && uri.scheme == 'http')) {
      return null;
    }
    return uri;
  }
}
