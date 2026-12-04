enum AppEnvironment {
  development,
  staging,
  production;

  static const String _name = String.fromEnvironment(
    'APP_ENV',
    defaultValue: 'development',
  );
  static const String apiBaseUrl = String.fromEnvironment('API_BASE_URL');

  static AppEnvironment get current => switch (_name) {
    'staging' => AppEnvironment.staging,
    'production' => AppEnvironment.production,
    'development' => AppEnvironment.development,
    _ => throw StateError('Unsupported APP_ENV value: $_name'),
  };
}
