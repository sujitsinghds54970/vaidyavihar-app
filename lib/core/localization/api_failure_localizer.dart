import '../../l10n/app_localizations.dart';
import '../errors/app_failure.dart';

String localizeApiFailure(AppLocalizations strings, AppFailure failure) {
  return switch (failure.code) {
    'challenge_expired' => strings.codeExpired,
    'network_timeout' => strings.networkTimeout,
    'network_unavailable' => strings.networkUnavailable,
    'authentication_required' => strings.authenticationRequired,
    'rate_limited' => strings.rateLimited,
    'service_unavailable' => strings.serviceUnavailable,
    'invalid_request' => strings.invalidRequest,
    'request_cancelled' => strings.requestCancelled,
    _ => strings.requestFailed,
  };
}
