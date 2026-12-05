import '../../../core/security/secure_token_store.dart';
import '../../../core/errors/app_failure.dart';
import '../domain/session_tokens.dart';
import 'api_authentication_repository.dart';

class AuthenticationSession {
  AuthenticationSession({required this._repository, required this._tokenStore});

  final AuthenticationRepository _repository;
  final SecureTokenStore _tokenStore;
  Future<SessionTokens>? _refreshInProgress;

  Future<void> signInWithPatientId({
    required String patientId,
    required String password,
  }) async {
    final tokens = await _repository.signInWithPatientId(
      patientId: patientId,
      password: password,
    );
    await _save(tokens);
  }

  Future<OtpChallenge> requestGuestOtp(String phoneNumber) {
    return _repository.requestGuestOtp(phoneNumber);
  }

  Future<void> verifyGuestOtp({
    required String challengeId,
    required String code,
  }) async {
    final tokens = await _repository.verifyGuestOtp(
      challengeId: challengeId,
      code: code,
    );
    await _save(tokens);
  }

  Future<SessionTokens> refresh() {
    final activeRefresh = _refreshInProgress;
    if (activeRefresh != null) return activeRefresh;

    final refresh = _refreshAndSave();
    _refreshInProgress = refresh;
    return refresh.whenComplete(() {
      if (identical(_refreshInProgress, refresh)) {
        _refreshInProgress = null;
      }
    });
  }

  Future<void> signOut() async {
    final accessToken = await _tokenStore.readAccessToken();
    try {
      if (accessToken != null) await _repository.revokeSession(accessToken);
    } finally {
      await _tokenStore.clear();
    }
  }

  Future<SessionTokens> _refreshAndSave() async {
    final refreshToken = await _tokenStore.readRefreshToken();
    if (refreshToken == null || refreshToken.isEmpty) {
      await _tokenStore.clear();
      throw const AppFailure(
        code: 'authentication_required',
        message: 'Your session has expired. Please sign in again.',
      );
    }
    try {
      final tokens = await _repository.refreshSession(refreshToken);
      await _save(tokens);
      return tokens;
    } catch (_) {
      await _tokenStore.clear();
      rethrow;
    }
  }

  Future<void> _save(SessionTokens tokens) async {
    try {
      await _tokenStore.writeRefreshToken(tokens.refreshToken);
      await _tokenStore.writeAccessToken(tokens.accessToken);
    } catch (_) {
      await _tokenStore.clear();
      rethrow;
    }
  }
}
