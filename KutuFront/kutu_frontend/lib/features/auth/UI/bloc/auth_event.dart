part of 'auth_bloc.dart';

abstract class AuthEvent {}

class CheckAuthStatusRequested extends AuthEvent {}

class LoginRequested extends AuthEvent {
  final String email;
  final String password;

  LoginRequested({required this.email, required this.password});
}

class RegisterRequested extends AuthEvent {
  final String username;
  final String email;
  final String password;

  RegisterRequested({
    required this.username,
    required this.email,
    required this.password,
  });
}

class VerifyEmailRequested extends AuthEvent {
  final int userId;
  final String verificationCode;

  VerifyEmailRequested({required this.userId, required this.verificationCode});
}

class ResendVerificationRequested extends AuthEvent {
  final String email;

  ResendVerificationRequested({required this.email});
}

class LogoutRequested extends AuthEvent {}

class GetCurrentUserRequested extends AuthEvent {}

class MarkOnboardingCompleteEvent extends AuthEvent {}
