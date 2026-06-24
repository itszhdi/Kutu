import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kutu_frontend/core/errors/failures.dart';
import 'package:kutu_frontend/features/schedule/domain/entities/advice_responce.dart';
import 'package:kutu_frontend/features/schedule/domain/entities/care_item_entity.dart';
import 'package:kutu_frontend/features/schedule/domain/usecases/add_care_item.dart';
import 'package:kutu_frontend/features/schedule/domain/usecases/add_user_cosmetic_to_care.dart';
import 'package:kutu_frontend/features/schedule/domain/usecases/delete_care_item.dart';
import 'package:kutu_frontend/features/schedule/domain/usecases/get_daily_tips_usecase.dart';
import 'package:kutu_frontend/features/schedule/domain/usecases/get_my_care.dart';
import 'package:kutu_frontend/features/schedule/domain/usecases/save_care.dart';

part 'care_event.dart';
part 'care_state.dart';

class CareBloc extends Bloc<CareEvent, CareState> {
  final GetMyCareUseCase getMyCare;
  final SaveCareRoutineUseCase saveCareRoutine;
  final DeleteCareItemUseCase deleteCareItem;
  final GetDailyTipsUseCase getDailyTips;
  final AddCareItemUseCase addCareItem;
  final AddUserCosmeticToCareUseCase addUserCosmeticToCare;

  CareBloc({
    required this.getMyCare,
    required this.saveCareRoutine,
    required this.deleteCareItem,
    required this.getDailyTips,
    required this.addCareItem,
    required this.addUserCosmeticToCare,
  }) : super(CareInitial()) {
    on<LoadMyCareEvent>((event, emit) async {
      emit(CareLoading());

      final result = await getMyCare();

      result.fold(
        (failure) => emit(CareError(failure.message)),
        (items) => emit(CareLoaded(items)),
      );
    });

    on<AddCareItemEvent>((event, emit) async {
      emit(CareLoading());
      final result = await addCareItem(
        event.cosmeticId,
        replaceCareId: event.replaceCareId,
      );

      await result.fold(
        (failure) async {
          if (failure is ReplaceCategoryFailure ||
              failure is ReplaceMaxFailure) {
            final careResult = await getMyCare();
            careResult.fold(
              (f) => emit(CareAddError(f.message)),
              (items) => emit(
                CareNeedsReplacement(
                  message: failure.message,
                  isCategoryLimit: failure is ReplaceCategoryFailure,
                  items: items,
                ),
              ),
            );
          } else if (failure is ConflictFailure) {
            final careResult = await getMyCare();
            careResult.fold(
              (f) => emit(CareAddError(f.message)),
              (items) => emit(
                CareHasConflict(
                  message: failure.message,
                  conflictingProductNames: failure.conflictingProducts,
                  currentCareItems: items,
                  pendingCosmeticId: event.cosmeticId,
                ),
              ),
            );
          } else {
            emit(CareAddError(failure.message));
          }
        },
        (_) async {
          emit(CareAddSuccess());
          add(LoadMyCareEvent());
        },
      );
    });

    on<SaveCareRoutineEvent>((event, emit) async {
      emit(CareSaving());

      final result = await saveCareRoutine(event.selectedProducts);

      result.fold((failure) => emit(CareSaveError(failure.message)), (_) {
        emit(CareSaveSuccess());
        add(LoadMyCareEvent());
      });
    });

    on<DeleteCareItemEvent>((event, emit) async {
      final result = await deleteCareItem(event.careId);

      result.fold((failure) => emit(CareError(failure.message)), (_) {
        emit(CareDeleteSuccess());
        add(LoadMyCareEvent());
      });
    });

    on<ClearCareCache>((event, emit) {
      emit(CareInitial());
    });

    on<LoadDailyTipsEvent>((event, emit) async {
      emit(DailyTipsLoading());

      final result = await getDailyTips(lat: event.lat, lon: event.lon);

      result.fold(
        (failure) => emit(DailyTipsError(failure.message)),
        (data) => emit(DailyTipsLoaded(data)),
      );
    });
    on<AddUserCosmeticToCareEvent>((event, emit) async {
      emit(CareLoading());
      final result = await addUserCosmeticToCare(
        event.userCosmeticId,
        replaceCareId: event.replaceCareId,
      );

      await result.fold(
        (failure) async {
          if (failure is ReplaceCategoryFailure ||
              failure is ReplaceMaxFailure) {
            final careResult = await getMyCare();
            careResult.fold(
              (f) => emit(CareAddError(f.message)),
              (items) => emit(
                CareNeedsReplacement(
                  message: failure.message,
                  isCategoryLimit: failure is ReplaceCategoryFailure,
                  items: items,
                ),
              ),
            );
          } else if (failure is ConflictFailure) {
            final careResult = await getMyCare();
            careResult.fold(
              (f) => emit(CareAddError(f.message)),
              (items) => emit(
                CareHasConflict(
                  message: failure.message,
                  conflictingProductNames: failure.conflictingProducts,
                  currentCareItems: items,
                  pendingUserCosmeticId: event.userCosmeticId,
                ),
              ),
            );
          } else {
            emit(CareAddError(failure.message));
          }
        },
        (_) async {
          emit(CareAddSuccess());
          add(LoadMyCareEvent());
        },
      );
    });

    on<DeleteConflictingAndAddEvent>((event, emit) async {
      emit(CareLoading());

      for (final careId in event.conflictingCareIds) {
        final deleteResult = await deleteCareItem(careId);
        final failed = deleteResult.fold(
          (failure) {
            emit(CareAddError(failure.message));
            return true;
          },
          (_) => false,
        );
        if (failed) return;
      }

      if (event.cosmeticId != null) {
        final addResult = await addCareItem(event.cosmeticId!);
        addResult.fold(
          (failure) => emit(CareAddError(failure.message)),
          (_) {
            emit(CareAddSuccess());
            add(LoadMyCareEvent());
          },
        );
      } else if (event.userCosmeticId != null) {
        final addResult = await addUserCosmeticToCare(event.userCosmeticId!);
        addResult.fold(
          (failure) => emit(CareAddError(failure.message)),
          (_) {
            emit(CareAddSuccess());
            add(LoadMyCareEvent());
          },
        );
      }
    });
  }
}
