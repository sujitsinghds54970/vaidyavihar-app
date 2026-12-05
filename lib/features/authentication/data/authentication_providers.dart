import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/config/app_environment.dart';
import '../../../core/network/api_client_provider.dart';
import '../../../core/security/secure_token_store.dart';
import 'api_authentication_repository.dart';
import 'authentication_session.dart';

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
  );
});
