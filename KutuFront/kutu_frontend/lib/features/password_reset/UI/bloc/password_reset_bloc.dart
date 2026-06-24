import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kutu_frontend/features/password_reset/domain/repositories/password_reset_repository.dart';
import 'package:kutu_frontend/features/password_reset/domain/entities/temp_token_entity.dart';

part 'password_reset_event.dart';
part 'password_reset_state.dart';

class PasswordResetBloc extends Bloc<PasswordResetEvent, PasswordResetState> {
  final PasswordResetRepository _repository;

  String? _email;
  TempTokenEntity? _tempTokenEntity;

  PasswordResetBloc(this._repository) : super(PasswordResetInitial()) {
    on<PasswordResetRequested>((event, emit) async {
      emit(PasswordResetLoading());
      try {
        await _repository.requestPasswordReset(event.email);
        _email = event.email;
        emit(PasswordResetEmailSentSuccess(email: event.email));
      } catch (e) {
        emit(PasswordResetFailure(e.toString()));
      }
    });

    on<PasswordResetCodeVerified>((event, emit) async {
      emit(PasswordResetLoading());
      try {
        final tempTokenEntity = await _repository.verifyResetCode(
          event.email,
          event.code,
        );
        _tempTokenEntity = tempTokenEntity;
        emit(PasswordResetCodeVerifiedSuccess());
      } catch (e) {
        emit(PasswordResetFailure(e.toString()));
      }
    });

    on<PasswordResetConfirmRequested>((event, emit) async {
      if (_tempTokenEntity == null) {
        emit(PasswordResetFailure('Временный токен не найден'));
        return;
      }

      emit(PasswordResetLoading());
      try {
        await _repository.resetPassword(
          _tempTokenEntity!.token,
          event.newPassword,
          event.confirmPassword,
        );

        _tempTokenEntity = null;

        emit(PasswordResetCompleteSuccess());
      } catch (e) {
        emit(PasswordResetFailure(e.toString()));
      }
    });
  }

  String? get email => _email;
}
