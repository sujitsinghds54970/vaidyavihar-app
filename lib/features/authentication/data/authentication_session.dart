import 'dart:convert';

import 'package:crypto/crypto.dart';

import '../../../core/errors/app_failure.dart';
import '../../../core/security/secure_token_store.dart';
import '../domain/session_tokens.dart';
import 'api_authentication_repository.dart';
import 'patient_portal_session.dart';

class AuthenticationSession {
  AuthenticationSession({
    required this._repository,
    required this._tokenStore,
    this.patientPortalSession,
  });

  final AuthenticationRepository _repository;
  final SecureTokenStore _tokenStore;
  final PatientPortalSession? patientPortalSession;

  Future<void> signInWithPatientId({
    required String patientId,
    required String password,
  }) async {
    await patientPortalSession?.clear();
    final tokens = await _repository.signInWithPatientId(
      patientId: patientId,
      password: password,
    );
    final ownerScope = sha256
        .convert(utf8.encode('patient:${patientId.trim().toLowerCase()}'))
        .toString();
    await _save(tokens, ownerScope: ownerScope);
    await _signInPortal(patientId, password, ownerScope);
  }

  Future<GuestSession> createGuestSession({
    required String fullName,
    required String phone,
    String? challengeId,
    String? otpCode,
  }) async {
    await patientPortalSession?.clear();
    final session = await _repository.createGuestSession(
      fullName: fullName,
      phone: phone,
      challengeId: challengeId,
      otpCode: otpCode,
    );
    final ownerScope = sha256
        .convert(utf8.encode('guest:${session.accessToken}'))
        .toString();
    try {
      await _tokenStore.clearAuthentication();
      await _tokenStore.writeAccessToken(session.accessToken);
      await _tokenStore.writeOwnerScope(ownerScope);
    } on Exception {
      await _tokenStore.clearAuthentication();
      rethrow;
    }
    return session;
  }

  Future<OtpChallenge> requestGuestOtp(String phoneNumber) {
    return requestOtp(purpose: OtpPurpose.guestBooking, phone: phoneNumber);
  }

  Future<OtpChallenge> requestOtp({
    required OtpPurpose purpose,
    String? phone,
    String? patientId,
  }) {
    return _repository.requestOtp(
      purpose: purpose,
      phone: phone,
      patientId: patientId,
    );
  }

  Future<void> activatePatientAccount({
    required String patientId,
    required String challengeId,
    required String otpCode,
    required String newPassword,
  }) async {
    await patientPortalSession?.clear();
    final tokens = await _repository.activatePatientAccount(
      patientId: patientId,
      challengeId: challengeId,
      otpCode: otpCode,
      newPassword: newPassword,
    );
    final ownerScope = sha256
        .convert(utf8.encode('patient:${patientId.trim().toLowerCase()}'))
        .toString();
    await _save(tokens, ownerScope: ownerScope);
    await _signInPortal(patientId, newPassword, ownerScope);
  }

  Future<void> verifyGuestOtp({
    required String challengeId,
    required String code,
  }) async {
    await patientPortalSession?.clear();
    final tokens = await _repository.verifyGuestOtp(
      challengeId: challengeId,
      code: code,
    );
    final ownerScope = sha256
        .convert(utf8.encode('guest:${tokens.accessToken}'))
        .toString();
    await _save(tokens, ownerScope: ownerScope);
  }

  Future<SessionTokens> refresh() async {
    final refreshToken = await _tokenStore.readRefreshToken();
    final ownerScope = await _tokenStore.readOwnerScope();
    if (refreshToken == null ||
        refreshToken.isEmpty ||
        ownerScope == null ||
        ownerScope.isEmpty) {
      await _tokenStore.clearAuthentication();
      throw const AppFailure(
        code: 'authentication_required',
        message: 'Your session has expired. Please sign in again.',
      );
    }
    try {
      final tokens = await _repository.refreshSession(refreshToken);
      await _save(tokens, ownerScope: ownerScope);
      return tokens;
    } on AppFailure catch (failure) {
      if (failure.code == 'authentication_required') {
        await _tokenStore.clearAuthentication();
      }
      rethrow;
    }
  }

  Future<void> signOut() async {
    final accessToken = await _tokenStore.readAccessToken();
    try {
      if (accessToken != null && accessToken.isNotEmpty) {
        await _repository.revokeSession(accessToken);
      }
    } finally {
      await _tokenStore.clearAuthentication();
      await patientPortalSession?.clear();
    }
  }

  Future<void> _signInPortal(
    String patientId,
    String password,
    String ownerScope,
  ) async {
    try {
      await patientPortalSession?.signIn(
        patientId: patientId,
        password: password,
        ownerScope: ownerScope,
      );
    } on Exception {
      // Other mobile features remain available if the portal is unavailable.
      await patientPortalSession?.clear();
    }
  }

  Future<void> _save(SessionTokens tokens, {required String ownerScope}) async {
    try {
      await _tokenStore.clearAuthentication();
      await _tokenStore.writeOwnerScope(ownerScope);
      if (tokens.refreshToken.isNotEmpty) {
        await _tokenStore.writeRefreshToken(tokens.refreshToken);
      }
      await _tokenStore.writeAccessToken(tokens.accessToken);
    } on Exception {
      await _tokenStore.clearAuthentication();
      rethrow;
    }
  }
}
