import 'package:flutter/foundation.dart';
import 'package:kutu_frontend/core/storage/token_storage.dart';
import 'package:kutu_frontend/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:kutu_frontend/features/auth/data/models/auth_models.dart';
import 'package:kutu_frontend/features/auth/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource _remoteDataSource;
  final TokenStorage _tokenStorage;

  AuthRepositoryImpl({
    required AuthRemoteDataSource remoteDataSource,
    required TokenStorage tokenStorage,
  }) : _remoteDataSource = remoteDataSource,
       _tokenStorage = tokenStorage;

  @override
  Future<RegisterResponse> signUp({
    required String username,
    required String email,
    required String password,
  }) async {
    final request = UserRegisterRequest(
      username: username,
      email: email,
      password: password,
    );
    return await _remoteDataSource.register(request);
  }

  @override
  Future<void> verifyEmail({
    required int userId,
    required String verificationCode,
  }) async {
    final request = EmailVerificationRequest(
      userId: userId,
      verificationCode: verificationCode,
    );
    final tokenResponse = await _remoteDataSource.verifyEmail(request);

    await _tokenStorage.saveTokens(
      accessToken: tokenResponse.accessToken,
      refreshToken: tokenResponse.refreshToken,
    );
    await _tokenStorage.saveUserId(userId);
  }

  @override
  Future<Map<String, dynamic>> resendVerificationCode(String email) async {
    final request = ResendVerificationRequest(email: email);
    return await _remoteDataSource.resendVerification(request);
  }

  @override
  Future<void> signIn({required String email, required String password}) async {
    final request = UserLoginRequest(email: email, password: password);
    final tokenResponse = await _remoteDataSource.login(request);

    await _tokenStorage.saveTokens(
      accessToken: tokenResponse.accessToken,
      refreshToken: tokenResponse.refreshToken,
    );

    final user = await _remoteDataSource.getCurrentUser();
    await _tokenStorage.saveUserId(user.userId);
  }

  @override
  Future<void> signOut() async {
    try {
      await _remoteDataSource.logout();
    } catch (e) {
      debugPrint('Remote logout failed: $e');
    }

    await _tokenStorage.clearTokens();
  }

  @override
  Future<UserModel> getCurrentUser() async {
    return await _remoteDataSource.getCurrentUser();
  }

  @override
  Future<bool> isAuthenticated() async {
    return _tokenStorage.hasTokens();
  }

  @override
  Future<void> refreshToken() async {
    final refreshToken = _tokenStorage.getRefreshToken();
    if (refreshToken == null) {
      throw Exception('No refresh token available');
    }

    final request = RefreshTokenRequest(refreshToken: refreshToken);
    final tokenResponse = await _remoteDataSource.refreshToken(request);

    await _tokenStorage.saveTokens(
      accessToken: tokenResponse.accessToken,
      refreshToken: tokenResponse.refreshToken,
    );
  }
}
