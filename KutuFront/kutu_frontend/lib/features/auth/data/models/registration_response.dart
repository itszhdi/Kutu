class RegisterResponse {
  final int userId;
  final String message;
  final String email;

  RegisterResponse({
    required this.message,
    required this.email,
    required this.userId,
  });

  factory RegisterResponse.fromJson(Map<String, dynamic> json) =>
      RegisterResponse(
        message: json['message'],
        email: json['email'],
        userId: json['user_id'],
      );
}
