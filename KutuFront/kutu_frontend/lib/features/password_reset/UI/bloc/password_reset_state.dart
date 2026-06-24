part of 'password_reset_bloc.dart';

abstract class PasswordResetState {}

class PasswordResetInitial extends PasswordResetState {}

class PasswordResetLoading extends PasswordResetState {}

class PasswordResetEmailSentSuccess extends PasswordResetState {
  final String email;
  PasswordResetEmailSentSuccess({required this.email});
}

class PasswordResetCodeVerifiedSuccess extends PasswordResetState {}

class PasswordResetCompleteSuccess extends PasswordResetState {}

class PasswordResetFailure extends PasswordResetState {
  final String message;
  PasswordResetFailure(this.message);
}
