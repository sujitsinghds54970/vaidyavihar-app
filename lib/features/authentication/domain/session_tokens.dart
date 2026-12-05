class SessionTokens {
  const SessionTokens({required this.accessToken, required this.refreshToken});

  final String accessToken;
  final String refreshToken;
}

class OtpChallenge {
  const OtpChallenge({required this.challengeId, required this.expiresAt});

  final String challengeId;
  final DateTime expiresAt;
}
