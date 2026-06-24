import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kutu_frontend/features/analyse/domain/entities/analyse_history_item.dart';
import 'package:kutu_frontend/features/analyse/domain/usecases/get_analyse_history.dart';
import 'package:kutu_frontend/features/analyse/domain/usecases/get_skin_types.dart';
import 'package:kutu_frontend/features/analyse/domain/usecases/save_age.dart';
import 'package:kutu_frontend/features/analyse/domain/usecases/save_sex.dart';
import 'package:kutu_frontend/features/analyse/domain/usecases/save_skin_details.dart';
import 'package:kutu_frontend/features/analyse/domain/usecases/save_skin_type.dart';
import 'package:kutu_frontend/features/analyse/domain/usecases/submit_skin_rating.dart';
import 'package:kutu_frontend/features/search/data/models/type_model.dart';

part 'analyse_event.dart';
part 'analyse_state.dart';

class AnalyseBloc extends Bloc<AnalyseEvent, AnalyseState> {
  final SaveBirthDateUseCase saveBirthDateUseCase;
  final SaveSexUseCase saveSexUseCase;
  final SaveSkinTypeUseCase saveSkinTypeUseCase;
  final SaveSkinDetailsUseCase saveSkinDetailsUseCase;
  final GetSkinTypesUseCase getSkinTypesUseCase;
  final GetAnalyseHistoryUseCase getAnalyseHistoryUseCase;
  final SubmitSkinRatingUseCase submitSkinRatingUseCase;

  AnalyseBloc({
    required this.saveBirthDateUseCase,
    required this.saveSexUseCase,
    required this.saveSkinTypeUseCase,
    required this.saveSkinDetailsUseCase,
    required this.getSkinTypesUseCase,
    required this.getAnalyseHistoryUseCase,
    required this.submitSkinRatingUseCase,
  }) : super(AnalyseInitial()) {
    on<SaveBirthDateEvent>(_onSaveBirthDate);
    on<SaveSexEvent>(_onSaveSex);
    on<SaveSkinTypeEvent>(_onSaveSkinType);
    on<SaveSkinDetailsEvent>(_onSaveSkinDetails);
    on<GetSkinTypesEvent>(_onGetSkinTypes);
    on<GetAnalyseHistoryEvent>(_onGetHistory);
    on<SubmitSkinRatingEvent>(_onSubmitSkinRating);
  }

  Future<void> _onSaveBirthDate(
    SaveBirthDateEvent event,
    Emitter<AnalyseState> emit,
  ) async {
    emit(AnalyseLoading());
    try {
      await saveBirthDateUseCase(event.birthDate);
      emit(AnalyseSuccess());
    } catch (e) {
      emit(AnalyseFailure(e.toString()));
    }
  }

  Future<void> _onSubmitSkinRating(
    SubmitSkinRatingEvent event,
    Emitter<AnalyseState> emit,
  ) async {
    emit(AnalyseLoading());
    try {
      await submitSkinRatingUseCase(event.rating);
      emit(AnalyseSuccess());
    } catch (e) {
      emit(AnalyseFailure(e.toString()));
    }
  }

  Future<void> _onSaveSex(
    SaveSexEvent event,
    Emitter<AnalyseState> emit,
  ) async {
    emit(AnalyseLoading());
    try {
      await saveSexUseCase(event.sex);
      emit(AnalyseSuccess());
    } catch (e) {
      emit(AnalyseFailure(e.toString()));
    }
  }

  Future<void> _onGetHistory(
    GetAnalyseHistoryEvent event,
    Emitter<AnalyseState> emit,
  ) async {
    emit(AnalyseLoading());
    try {
      final history = await getAnalyseHistoryUseCase();
      emit(AnalyseHistoryLoaded(history));
    } catch (e) {
      emit(AnalyseFailure(e.toString()));
    }
  }

  Future<void> _onSaveSkinDetails(
    SaveSkinDetailsEvent event,
    Emitter<AnalyseState> emit,
  ) async {
    emit(AnalyseLoading());
    try {
      await saveSkinDetailsUseCase(event.allergies, event.comment);
      emit(AnalyseSuccess());
    } catch (e) {
      emit(AnalyseFailure(e.toString()));
    }
  }

  Future<void> _onSaveSkinType(
    SaveSkinTypeEvent event,
    Emitter<AnalyseState> emit,
  ) async {
    emit(AnalyseLoading());
    try {
      await saveSkinTypeUseCase(event.skinTypes);
      emit(AnalyseSuccess());
    } catch (e) {
      emit(AnalyseFailure(e.toString()));
    }
  }

  Future<void> _onGetSkinTypes(
    GetSkinTypesEvent event,
    Emitter<AnalyseState> emit,
  ) async {
    emit(AnalyseLoading());
    try {
      final types = await getSkinTypesUseCase(event.lang);
      emit(SkinTypesLoaded(types));
    } catch (e) {
      emit(AnalyseFailure(e.toString()));
    }
  }
}
