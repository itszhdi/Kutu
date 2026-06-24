import 'package:kutu_frontend/features/password_reset/domain/entities/temp_token_entity.dart';

abstract class PasswordResetRepository {
  /// Запрос на сброс пароля (отправка кода на email)
  Future<void> requestPasswordReset(String email);

  /// Проверка кода и получение временного токена
  Future<TempTokenEntity> verifyResetCode(String email, String code);

  /// Установка нового пароля
  Future<void> resetPassword(
    String tempToken,
    String newPassword,
    String confirmPassword,
  );
}
