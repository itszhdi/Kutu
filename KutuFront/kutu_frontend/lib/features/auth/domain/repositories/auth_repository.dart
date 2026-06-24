import 'package:kutu_frontend/features/auth/data/models/auth_models.dart';

abstract class AuthRepository {
  Future<RegisterResponse> signUp({
    required String username,
    required String email,
    required String password,
  });

  Future<void> verifyEmail({
    required int userId,
    required String verificationCode,
  });

  Future<Map<String, dynamic>> resendVerificationCode(String email);

  Future<void> signIn({required String email, required String password});

  Future<void> signOut();

  Future<UserModel> getCurrentUser();

  Future<bool> isAuthenticated();

  Future<void> refreshToken();
}
