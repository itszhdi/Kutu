import 'package:dio/dio.dart';
import 'package:kutu_frontend/core/network/api_client.dart';
import 'package:kutu_frontend/features/auth/data/models/auth_models.dart';

abstract class AuthRemoteDataSource {
  Future<RegisterResponse> register(UserRegisterRequest request);
  Future<TokenResponse> verifyEmail(EmailVerificationRequest request);
  Future<Map<String, dynamic>> resendVerification(
    ResendVerificationRequest request,
  );
  Future<TokenResponse> login(UserLoginRequest request);
  Future<TokenResponse> refreshToken(RefreshTokenRequest request);
  Future<UserModel> getCurrentUser();
  Future<void> logout();
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final ApiClient _apiClient;

  AuthRemoteDataSourceImpl(this._apiClient);

  @override
  Future<RegisterResponse> register(UserRegisterRequest request) async {
    try {
      final response = await _apiClient.post(
        '/auth/sign-up',
        data: request.toJson(),
      );
      return RegisterResponse.fromJson(response.data);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<TokenResponse> verifyEmail(EmailVerificationRequest request) async {
    try {
      final response = await _apiClient.post(
        '/auth/verify-email',
        data: request.toJson(),
      );
      return TokenResponse.fromJson(response.data);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<Map<String, dynamic>> resendVerification(
    ResendVerificationRequest request,
  ) async {
    try {
      final response = await _apiClient.post(
        '/auth/resend-verification',
        data: request.toJson(),
      );
      return response.data;
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<TokenResponse> login(UserLoginRequest request) async {
    try {
      final response = await _apiClient.post(
        '/auth/sign-in',
        data: request.toJson(),
      );
      return TokenResponse.fromJson(response.data);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<TokenResponse> refreshToken(RefreshTokenRequest request) async {
    try {
      final response = await _apiClient.post(
        '/auth/refresh',
        data: request.toJson(),
      );
      return TokenResponse.fromJson(response.data);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<UserModel> getCurrentUser() async {
    try {
      final response = await _apiClient.get('/auth/user/me');
      return UserModel.fromJson(response.data);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<void> logout() async {
    try {
      await _apiClient.post('/auth/sign-out');
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  String _handleError(DioException error) {
    if (error.response != null) {
      final data = error.response!.data;
      final statusCode = error.response!.statusCode;

      String detail = '';
      if (data is Map && data.containsKey('detail')) {
        detail = data['detail'].toString();
      }

      const errorMapping = {
        'Incorrect email or password': 'errIncorrectEmailOrPassword',
        'User not found': 'errUserNotFound',
        'User already exists': 'errUserAlreadyExists',
        'Invalid verification code': 'errInvalidVerificationCode',
        'Password mismatch': 'errorPasswordMismatch',
      };

      if (errorMapping.containsKey(detail)) {
        return errorMapping[detail]!;
      }

      switch (statusCode) {
        case 401:
          return 'errIncorrectEmailOrPassword';
        case 404:
          return 'errResourceNotFound';
        case 409:
          return 'errConflict';
        case 500:
          return 'errInternalServer';
      }

      if (detail.isNotEmpty) return detail;
    }

    return 'errUnknown';
  }
}
