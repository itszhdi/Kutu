import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kutu_frontend/features/settings/data/usecases/get_statistics_usecase.dart';
import 'package:kutu_frontend/features/settings/domain/entities/user_statistics.dart';

part 'statistic_event.dart';
part 'statistic_state.dart';

class StatisticsBloc extends Bloc<StatisticsEvent, StatisticsState> {
  final GetStatisticsUseCase _getStatistics;

  StatisticsBloc({required GetStatisticsUseCase getStatistics})
    : _getStatistics = getStatistics,
      super(const StatisticsInitial()) {
    on<StatisticsLoadRequested>(_onLoad);
    on<StatisticsRefreshRequested>(_onRefresh);
  }

  Future<void> _onLoad(
    StatisticsLoadRequested event,
    Emitter<StatisticsState> emit,
  ) async {
    emit(const StatisticsLoading());
    await _fetchAndEmit(emit);
  }

  Future<void> _onRefresh(
    StatisticsRefreshRequested event,
    Emitter<StatisticsState> emit,
  ) async {
    // При рефреше сохраняем текущие данные видимыми, не показываем спиннер
    await _fetchAndEmit(emit);
  }

  Future<void> _fetchAndEmit(Emitter<StatisticsState> emit) async {
    final result = await _getStatistics();
    result.fold(
      (failure) => emit(StatisticsError(failure.message)),
      (data) => emit(StatisticsLoaded(data)),
    );
  }
}
