import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:kutu_frontend/features/product/domain/entities/product.dart';
import 'package:kutu_frontend/features/recommendations/domain/entities/recommendation_step.dart';
import 'package:kutu_frontend/features/recommendations/domain/repositories/recommendation_repository.dart';
import 'package:kutu_frontend/features/schedule/domain/entities/care_save_request.dart';
import 'package:kutu_frontend/features/schedule/domain/repositories/care_repository.dart';
part 'recommendation_state.dart';
part 'recommendation_event.dart';

// --- BLOC ---
class RecommendationBloc
    extends Bloc<RecommendationEvent, RecommendationState> {
  final RecommendationRepository repository;
  final CareRepository careRepository;

  List<String> _cachedCountries = [];

  RecommendationBloc({required this.repository, required this.careRepository})
    : super(RecommendationInitial()) {
    on<FetchRecommendationsEvent>((event, emit) async {
      emit(RecommendationLoading());

      if (_cachedCountries.isEmpty) {
        final countriesResult = await repository.getRecommendationCountries();
        countriesResult.fold(
          (_) {},
          (countries) => _cachedCountries = countries,
        );
      }

      final result = await repository.getRecommendations(
        brandCountry: event.brandCountry,
        sortBy: event.sortBy,
      );

      await result.fold(
        (failure) async {
          if (failure.message.contains('404') ||
              failure.message.contains('not found') ||
              failure.message.contains('empty')) {
            add(GenerateRecommendationsEvent());
          } else {
            emit(RecommendationError(failure.message));
          }
        },
        (steps) async {
          if (steps.isEmpty) {
            add(GenerateRecommendationsEvent());
          } else {
            emit(RecommendationLoaded(steps, countries: _cachedCountries));
          }
        },
      );
    });

    on<ClearRecommendationCacheEvent>((event, emit) {
      _cachedCountries = [];
    });

    on<GenerateRecommendationsEvent>((event, emit) async {
      emit(RecommendationLoading());
      final result = await repository.generateRecommendations();

      result.fold(
        (failure) => emit(RecommendationError(failure.message)),
        (_) => add(FetchRecommendationsEvent()),
      );
    });

    on<SaveCarePlanEvent>((event, emit) async {
      final currentState = state;
      emit(RecommendationSaving());

      final List<CareSaveRequestItem> itemsToSave = [];
      event.selectedProducts.forEach((step, productIds) {
        for (var id in productIds) {
          final product = event.productById[id];
          itemsToSave.add(
            CareSaveRequestItem(
              step: step,
              cosmeticId: int.parse(id),
              isUserProduct: product?.isUserProduct ?? false,
            ),
          );
        }
      });

      final result = await careRepository.saveCareRoutine(itemsToSave);

      result.fold((failure) {
        emit(RecommendationError(failure.message));
        if (currentState is RecommendationLoaded) {
          emit(currentState);
        }
      }, (_) => emit(RecommendationSaveSuccess()));
    });
  }
}
