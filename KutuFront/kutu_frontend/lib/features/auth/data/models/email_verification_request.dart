class EmailVerificationRequest {
  final int userId;
  final String verificationCode;

  EmailVerificationRequest({
    required this.userId,
    required this.verificationCode,
  });

  Map<String, dynamic> toJson() => {
    'user_id': userId,
    'verification_code': verificationCode,
  };
}
