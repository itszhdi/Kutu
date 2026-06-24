import 'package:shared_preferences/shared_preferences.dart';

class TokenStorage {
  static const String _accessTokenKey = 'access_token';
  static const String _refreshTokenKey = 'refresh_token';
  static const String _userIdKey = 'user_id';

  final SharedPreferences _prefs;

  TokenStorage(this._prefs);

  // Сохранение токенов
  Future<void> saveTokens({
    required String accessToken,
    required String refreshToken,
  }) async {
    await _prefs.setString(_accessTokenKey, accessToken);
    await _prefs.setString(_refreshTokenKey, refreshToken);
  }

  // Получение access токена
  String? getAccessToken() {
    return _prefs.getString(_accessTokenKey);
  }

  // Получение refresh токена
  String? getRefreshToken() {
    return _prefs.getString(_refreshTokenKey);
  }

  // Сохранение ID пользователя
  Future<void> saveUserId(int userId) async {
    await _prefs.setInt(_userIdKey, userId);
  }

  // Получение ID пользователя
  int? getUserId() {
    return _prefs.getInt(_userIdKey);
  }

  // Удаление всех токенов
  Future<void> clearTokens() async {
    await _prefs.remove(_accessTokenKey);
    await _prefs.remove(_refreshTokenKey);
    await _prefs.remove(_userIdKey);
  }

  // Проверка наличия токенов
  bool hasTokens() {
    return _prefs.containsKey(_accessTokenKey) &&
        _prefs.containsKey(_refreshTokenKey);
  }
}
