part of 'password_reset_bloc.dart';

abstract class PasswordResetEvent {}

class PasswordResetRequested extends PasswordResetEvent {
  final String email;

  PasswordResetRequested({required this.email});
}

class PasswordResetCodeVerified extends PasswordResetEvent {
  final String email;
  final String code;

  PasswordResetCodeVerified({required this.email, required this.code});
}

// 👇 ИСПРАВЛЕНО: Добавлен аргумент confirmPassword
class PasswordResetConfirmRequested extends PasswordResetEvent {
  final String newPassword;
  final String confirmPassword;

  PasswordResetConfirmRequested({
    required this.newPassword,
    required this.confirmPassword,
  });
}
