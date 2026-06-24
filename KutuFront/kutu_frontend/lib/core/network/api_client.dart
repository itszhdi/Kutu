import 'package:dio/dio.dart';
import 'package:kutu_frontend/core/storage/token_storage.dart';
import 'package:kutu_frontend/core/utils/app_constans.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ApiClient {
  static const String baseUrl = api;
  static const String _localeKey = 'app_locale';
  static const String _defaultLocale = 'ru';

  late final Dio _dio;
  final TokenStorage _tokenStorage;
  final SharedPreferences _prefs;

  ApiClient(this._tokenStorage, this._prefs) {
    _dio = Dio(
      BaseOptions(
        baseUrl: baseUrl,
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
        headers: {'Content-Type': 'application/json'},
      ),
    );

    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          options.headers['Accept-Language'] =
              _prefs.getString(_localeKey) ?? _defaultLocale;

          if (!options.path.contains('/auth/sign-in') &&
              !options.path.contains('/auth/sign-up') &&
              !options.path.contains('/auth/refresh') &&
              !options.path.contains('/auth/password/forgot') &&
              !options.path.contains('/auth/password/verify-code') &&
              !options.path.contains('/auth/password/reset')) {
            final token = _tokenStorage.getAccessToken();

            if (token != null) {
              options.headers['Authorization'] = 'Bearer $token';
            }
          }

          return handler.next(options);
        },

        onResponse: (response, handler) {
          return handler.next(response);
        },

        onError: (error, handler) async {
          if (error.response?.statusCode == 401) {
            if (error.requestOptions.path.contains('/auth/refresh')) {
              await _tokenStorage.clearTokens();
              return handler.next(error);
            }

            try {
              final refreshToken = _tokenStorage.getRefreshToken();

              if (refreshToken != null) {
                final response = await _dio.post(
                  '/auth/refresh',
                  data: {'refresh_token': refreshToken},
                );

                final newAccessToken = response.data['access_token'];
                final newRefreshToken = response.data['refresh_token'];

                await _tokenStorage.saveTokens(
                  accessToken: newAccessToken,
                  refreshToken: newRefreshToken ?? refreshToken,
                );

                error.requestOptions.headers['Authorization'] =
                    'Bearer $newAccessToken';

                final retryResponse = await _dio.fetch(error.requestOptions);
                return handler.resolve(retryResponse);
              } else {
                await _tokenStorage.clearTokens();
              }
            } catch (e) {
              await _tokenStorage.clearTokens();
              return handler.reject(error);
            }
          }

          return handler.next(error);
        },
      ),
    );
  }

  Dio get dio => _dio;

  // GET запрос
  Future<Response> get(String path, {Map<String, dynamic>? queryParameters}) {
    return _dio.get(path, queryParameters: queryParameters);
  }

  // POST запрос
  Future<Response> post(String path, {dynamic data}) {
    return _dio.post(path, data: data);
  }

  // PUT запрос
  Future<Response> put(String path, {dynamic data}) {
    return _dio.put(path, data: data);
  }

  // DELETE запрос
  Future<Response> delete(String path, {dynamic data}) {
    return _dio.delete(path, data: data);
  }
}
