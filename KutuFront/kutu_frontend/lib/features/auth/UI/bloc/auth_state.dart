part of 'auth_bloc.dart';

abstract class AuthState {}

class AuthInitial extends AuthState {}

class AuthLoading extends AuthState {}

class AuthAuthenticated extends AuthState {
  final UserModel user;
  final bool isNewUser;

  AuthAuthenticated(this.user, {this.isNewUser = false});
}

class AuthUnauthenticated extends AuthState {}

class AuthAwaitingVerification extends AuthState {
  final int userId;
  final String message;
  final String email;

  AuthAwaitingVerification({
    required this.message,
    required this.email,
    required this.userId,
  });
}

class AuthVerificationResent extends AuthState {
  final String message;

  AuthVerificationResent(this.message);
}

class AuthFailure extends AuthState {
  final String error;

  AuthFailure(this.error);
}
