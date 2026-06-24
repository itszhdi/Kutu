import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kutu_frontend/features/auth/data/models/auth_models.dart';
import 'package:kutu_frontend/features/auth/domain/repositories/auth_repository.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthRepository _repository;

  AuthBloc(this._repository) : super(AuthInitial()) {
    on<CheckAuthStatusRequested>(_onCheckAuthStatus);
    on<LoginRequested>(_onLoginRequested);
    on<RegisterRequested>(_onRegisterRequested);
    on<VerifyEmailRequested>(_onVerifyEmailRequested);
    on<ResendVerificationRequested>(_onResendVerificationRequested);
    on<LogoutRequested>(_onLogoutRequested);
    on<GetCurrentUserRequested>(_onGetCurrentUserRequested);

    on<MarkOnboardingCompleteEvent>((event, emit) {
      if (state is AuthAuthenticated) {
        final currentState = state as AuthAuthenticated;
        emit(AuthAuthenticated(currentState.user, isNewUser: false));
      }
    });
  }

  Future<void> _onCheckAuthStatus(
    CheckAuthStatusRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    try {
      final isAuth = await _repository.isAuthenticated();
      if (isAuth) {
        final user = await _repository.getCurrentUser();
        emit(AuthAuthenticated(user));
      } else {
        emit(AuthUnauthenticated());
      }
    } catch (e) {
      await _repository.signOut();

      emit(AuthUnauthenticated());
    }
  }

  Future<void> _onLoginRequested(
    LoginRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    try {
      await _repository.signIn(email: event.email, password: event.password);
      final user = await _repository.getCurrentUser();
      emit(AuthAuthenticated(user));
    } catch (e) {
      emit(AuthFailure(e.toString()));
    }
  }

  Future<void> _onRegisterRequested(
    RegisterRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    try {
      final response = await _repository.signUp(
        username: event.username,
        email: event.email,
        password: event.password,
      );

      emit(
        AuthAwaitingVerification(
          userId: response.userId,
          message: response.message,
          email: response.email,
        ),
      );
    } catch (e) {
      emit(AuthFailure(e.toString()));
    }
  }

  Future<void> _onVerifyEmailRequested(
    VerifyEmailRequested event,
    Emitter<AuthState> emit,
  ) async {
    final currentState = state;
    final userId = event.userId;
    final email = currentState is AuthAwaitingVerification
        ? currentState.email
        : '';

    emit(AuthLoading());
    try {
      await _repository.verifyEmail(
        userId: event.userId,
        verificationCode: event.verificationCode,
      );

      final user = await _repository.getCurrentUser();

      emit(AuthAuthenticated(user, isNewUser: true));
    } catch (e) {
      emit(AuthFailure(e.toString()));
      await Future.delayed(const Duration(milliseconds: 100));
      if (currentState is AuthAwaitingVerification) {
        emit(currentState);
      } else {
        emit(
          AuthAwaitingVerification(
            userId: userId,
            message: 'msgVerificationRequired',
            email: email,
          ),
        );
      }
    }
  }

  Future<void> _onResendVerificationRequested(
    ResendVerificationRequested event,
    Emitter<AuthState> emit,
  ) async {
    final currentState = state;

    try {
      final response = await _repository.resendVerificationCode(event.email);

      emit(AuthVerificationResent(response['message'] ?? 'codeResentMessage'));

      // Сразу возвращаемся к состоянию ожидания
      await Future.delayed(const Duration(milliseconds: 100));
      if (currentState is AuthAwaitingVerification) {
        emit(currentState);
      }
    } catch (e) {
      emit(AuthFailure(e.toString()));
      await Future.delayed(const Duration(milliseconds: 100));
      if (currentState is AuthAwaitingVerification) {
        emit(currentState);
      } else {
        emit(AuthUnauthenticated());
      }
    }
  }

  Future<void> _onLogoutRequested(
    LogoutRequested event,
    Emitter<AuthState> emit,
  ) async {
    await _repository.signOut();
    emit(AuthUnauthenticated());
  }

  Future<void> _onGetCurrentUserRequested(
    GetCurrentUserRequested event,
    Emitter<AuthState> emit,
  ) async {
    try {
      final user = await _repository.getCurrentUser();
      emit(AuthAuthenticated(user));
    } catch (e) {
      emit(AuthFailure(e.toString()));
      await Future.delayed(const Duration(milliseconds: 100));
      emit(AuthUnauthenticated());
    }
  }
}
