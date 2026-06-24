import 'dart:io';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:kutu_frontend/features/account/domain/entities/user.dart';
import 'package:kutu_frontend/features/account/domain/repositories/account_repository.dart';
import 'package:kutu_frontend/features/analyse/domain/entities/skin_analysis_result.dart';
import 'package:kutu_frontend/generated/l10n.dart';

part 'account_event.dart';
part 'account_state.dart';

class AccountBloc extends Bloc<AccountEvent, AccountState> {
  final AccountRepository _repository;

  AccountBloc(this._repository) : super(const AccountState()) {
    on<AccountDataFetched>(_onAccountDataFetched);
    on<AccountInfoUpdated>(_onAccountInfoUpdated);
    on<AccountEmailUpdated>(_onAccountEmailUpdated);
    on<AccountPasswordUpdated>(_onAccountPasswordUpdated);
    on<AccountDeleted>(_onAccountDeleted);
    on<AccountPhotoUpdated>(_onAccountPhotoUpdated);
  }

  Future<void> _onAccountDataFetched(
    AccountDataFetched event,
    Emitter<AccountState> emit,
  ) async {
    emit(
      state.copyWith(
        status: AccountStatus.loading,
        lastAction: AccountAction.fetch,
      ),
    );
    try {
      final user = await _repository.getUserInfo();
      emit(
        state.copyWith(
          status: AccountStatus.success,
          user: user,
          lastAction: AccountAction.fetch,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: AccountStatus.failure,
          errorMessage: e.toString(),
          lastAction: AccountAction.fetch,
        ),
      );
    }
  }

  Future<void> _onAccountInfoUpdated(
    AccountInfoUpdated event,
    Emitter<AccountState> emit,
  ) async {
    if (state.user == null) return;

    emit(
      state.copyWith(
        status: AccountStatus.loading,
        lastAction: AccountAction.updateInfo,
      ),
    );
    try {
      final updatedData = await _repository.updatePersonalInfo(
        userId: state.user!.userId,
        username: event.username,
        birthDate: event.birthDate,
        sex: event.sex,
      );

      final updatedUser = state.user!.copyWith(
        username: updatedData.username,
        age: updatedData.age,
        sex: updatedData.sex,
      );

      emit(
        state.copyWith(
          status: AccountStatus.success,
          user: updatedUser,
          actionMessage: S.current.accountDataUpdated,
          lastAction: AccountAction.updateInfo,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: AccountStatus.failure,
          errorMessage: e.toString(),
          lastAction: AccountAction.updateInfo,
        ),
      );
    }
  }

  Future<void> _onAccountEmailUpdated(
    AccountEmailUpdated event,
    Emitter<AccountState> emit,
  ) async {
    if (state.user == null) return;

    emit(
      state.copyWith(
        status: AccountStatus.loading,
        lastAction: AccountAction.updateEmail,
      ),
    );
    try {
      final updatedData = await _repository.updateEmail(
        userId: state.user!.userId,
        newEmail: event.newEmail,
      );

      final updatedUser = state.user!.copyWith(
        email: updatedData.email,
        verified: false,
      );

      emit(
        state.copyWith(
          status: AccountStatus.success,
          user: updatedUser,
          actionMessage: S.current.accountEmailUpdatedCheck,
          lastAction: AccountAction.updateEmail,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: AccountStatus.failure,
          errorMessage: e.toString(),
          lastAction: AccountAction.updateEmail,
        ),
      );
    }
  }

  Future<void> _onAccountPasswordUpdated(
    AccountPasswordUpdated event,
    Emitter<AccountState> emit,
  ) async {
    if (state.user == null) return;

    emit(
      state.copyWith(
        status: AccountStatus.loading,
        lastAction: AccountAction.changePassword,
      ),
    );
    try {
      await _repository.updatePassword(
        userId: state.user!.userId,
        oldPassword: event.oldPassword,
        newPassword: event.newPassword,
      );
      emit(
        state.copyWith(
          status: AccountStatus.actionSuccess,
          actionMessage: S.current.accountPasswordChanged,
          lastAction: AccountAction.changePassword,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: AccountStatus.failure,
          errorMessage: e.toString(),
          lastAction: AccountAction.changePassword,
        ),
      );
    }
  }

  Future<void> _onAccountDeleted(
    AccountDeleted event,
    Emitter<AccountState> emit,
  ) async {
    if (state.user == null) return;

    emit(
      state.copyWith(
        status: AccountStatus.loading,
        lastAction: AccountAction.delete,
      ),
    );
    try {
      await _repository.deleteAccount();
      emit(
        state.copyWith(
          status: AccountStatus.actionSuccess,
          actionMessage: S.current.accountDeleted,
          lastAction: AccountAction.delete,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: AccountStatus.failure,
          errorMessage: e.toString(),
          lastAction: AccountAction.delete,
        ),
      );
    }
  }

  Future<void> _onAccountPhotoUpdated(
    AccountPhotoUpdated event,
    Emitter<AccountState> emit,
  ) async {
    emit(
      state.copyWith(
        status: AccountStatus.loading,
        lastAction: AccountAction.updatePhoto,
      ),
    );

    try {
      final response = await _repository.uploadUserPhoto(event.imageFile);

      UserEntity? updatedUser;
      if (state.user != null) {
        updatedUser = state.user!.copyWith(
          userPhoto: response.avatarPath,
          overallScore: response.analysis.overallScore,
        );
      } else {
        updatedUser = await _repository.getUserInfo();
      }

      emit(
        state.copyWith(
          status: AccountStatus.success,
          user: updatedUser,
          actionMessage: S.current.accountPhotoUpdated,
          lastAction: AccountAction.updatePhoto,
          analysisResult: response.analysis,
        ),
      );
    } catch (e) {
      print("Ошибка загрузки фото: $e");
      emit(
        state.copyWith(
          status: AccountStatus.failure,
          errorMessage: e.toString(),
          lastAction: AccountAction.updatePhoto,
        ),
      );
    }
  }
}
