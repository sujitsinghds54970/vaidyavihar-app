import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/config/app_environment.dart';
import '../../../core/network/api_client_provider.dart';
import '../../../core/security/secure_token_store.dart';
import 'api_authentication_repository.dart';
import 'authentication_session.dart';
import 'patient_portal_session.dart';

final patientPortalSessionProvider = Provider<PatientPortalSession>((ref) {
  return PatientPortalSession(
    ref.watch(apiClientProvider).dio,
    SecurePatientPortalTokenStore(),
    ref.watch(secureTokenStoreProvider),
  );
});

final authenticationRepositoryProvider = Provider<AuthenticationRepository>((
  ref,
) {
  if (!AppEnvironment.liveApiEnabled) {
    return const DisabledAuthenticationRepository();
  }
  return ApiAuthenticationRepository(ref.watch(apiClientProvider).dio);
});

final authenticationSessionProvider = Provider<AuthenticationSession>((ref) {
  return AuthenticationSession(
    repository: ref.watch(authenticationRepositoryProvider),
    tokenStore: ref.watch(secureTokenStoreProvider),
    patientPortalSession: AppEnvironment.reportsApiEnabled
        ? ref.watch(patientPortalSessionProvider)
        : null,
  );
});

final authenticatedSessionProvider = FutureProvider<bool>((ref) async {
  final token = await ref.watch(secureTokenStoreProvider).readAccessToken();
  return token != null && token.isNotEmpty;
});
