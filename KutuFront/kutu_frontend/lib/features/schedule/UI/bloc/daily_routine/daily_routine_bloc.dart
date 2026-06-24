import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:kutu_frontend/core/services/notification_service.dart';
import 'package:kutu_frontend/features/schedule/domain/entities/daily_step.dart';
import 'package:kutu_frontend/features/schedule/domain/usecases/get_my_care.dart';
import 'package:kutu_frontend/features/schedule/domain/usecases/get_logs_by_date.dart';
import 'package:kutu_frontend/features/schedule/domain/usecases/toggle_routine_log.dart';
import 'package:kutu_frontend/features/notifications/UI/bloc/in_app_notification_bloc.dart';
import 'package:kutu_frontend/generated/l10n.dart';

part 'daily_routine_event.dart';
part 'daily_routine_state.dart';

class DailyRoutineBloc extends Bloc<DailyRoutineEvent, DailyRoutineState> {
  final GetMyCareUseCase getMyCare;
  final GetLogsByDateUseCase getLogsByDate;
  final ToggleRoutineLogUseCase toggleRoutineLog;
  final NotificationService notificationService;
  final InAppNotificationBloc inAppNotificationBloc;

  List<DailyStep>? _baseRoutine;

  final Map<String, List<DailyStep>> _completionCache = {};

  List<String> get _categoryOrder => const [
    'Очищение',
    'Тонизирование',
    'Увлажнение',
    'Уход за кожей вокруг глаз',
    'Питание',
    'Защита от солнца (SPF)',
    'Дополнительный уход',
  ];

  DailyRoutineBloc({
    required this.getMyCare,
    required this.getLogsByDate,
    required this.toggleRoutineLog,
    required this.notificationService,
    required this.inAppNotificationBloc,
  }) : super(RoutineLoading()) {
    on<LoadRoutine>(_onLoadRoutine);
    on<ToggleStepStatus>(_onToggleStep);
    on<ClearRoutineCache>((event, emit) {
      _baseRoutine = null;
      _completionCache.clear();
      emit(RoutineLoading());
    });
  }

  String _formatDateKey(DateTime date) =>
      "${date.year}-${date.month}-${date.day}";

  void _updateReminders(DateTime date, List<DailyStep> steps) {
    final now = DateTime.now();
    if (date.year != now.year ||
        date.month != now.month ||
        date.day != now.day) {
      return;
    }

    final morningSteps = steps.where((s) => s.isMorning).toList();
    final eveningSteps = steps.where((s) => !s.isMorning).toList();

    final isMorningDone =
        morningSteps.isNotEmpty && morningSteps.every((s) => s.isCompleted);
    final isEveningDone =
        eveningSteps.isNotEmpty && eveningSteps.every((s) => s.isCompleted);

    if (morningSteps.isNotEmpty) {
      notificationService.scheduleRoutineReminder(
        id: NotificationService.morningNotificationId,
        title: S.current.notificationMorningTitle,
        body: S.current.notificationMorningBody,
        hour: 9,
        minute: 0,
        isCompletedForToday: isMorningDone,
      );
    }

    if (eveningSteps.isNotEmpty) {
      notificationService.scheduleRoutineReminder(
        id: NotificationService.eveningNotificationId,
        title: S.current.notificationEveningTitle,
        body: S.current.notificationEveningBody,
        hour: 20,
        minute: 0,
        isCompletedForToday: isEveningDone,
      );
    }
  }

  Future<void> _onLoadRoutine(
    LoadRoutine event,
    Emitter<DailyRoutineState> emit,
  ) async {
    emit(RoutineLoading());
    final dateKey = _formatDateKey(event.date);

    if (_completionCache.containsKey(dateKey) &&
        _baseRoutine != null &&
        _baseRoutine!.isNotEmpty) {
      emit(RoutineLoaded(event.date, _completionCache[dateKey]!));
      return;
    }

    if (_baseRoutine == null || _baseRoutine!.isEmpty) {
      final careResult = await getMyCare();

      careResult.fold((failure) => emit(RoutineError(failure.message)), (
        careItems,
      ) {
        _baseRoutine = [];
        for (var item in careItems) {
          final String categoryName = item.cosmetic.category;

          if (item.period == 'weekly') {
            _baseRoutine!.add(
              DailyStep(
                id: '${item.careId}_weekly',
                title: item.cosmetic.productName,
                stepTypeId: item.step,
                stepName: categoryName,
                imageUrl: item.cosmetic.photo,
                isCompleted: false,
                isMorning: false,
                isWeekly: true,
              ),
            );
            continue;
          }

          if (item.period == 'morning' || item.period == 'both') {
            _baseRoutine!.add(
              DailyStep(
                id: '${item.careId}_morning',
                title: item.cosmetic.productName,
                stepTypeId: item.step,
                stepName: categoryName,
                imageUrl: item.cosmetic.photo,
                isCompleted: false,
                isMorning: true,
                isWeekly: false,
              ),
            );
          }
          if (item.period == 'evening' || item.period == 'both') {
            _baseRoutine!.add(
              DailyStep(
                id: '${item.careId}_evening',
                title: item.cosmetic.productName,
                stepTypeId: item.step,
                stepName: categoryName,
                imageUrl: item.cosmetic.photo,
                isCompleted: false,
                isMorning: false,
                isWeekly: false,
              ),
            );
          }
        }
        _baseRoutine!.sort((a, b) {
          int indexA = _categoryOrder.indexOf(a.stepName);
          int indexB = _categoryOrder.indexOf(b.stepName);
          if (indexA == -1) indexA = 99;
          if (indexB == -1) indexB = 99;
          return indexA.compareTo(indexB);
        });
      });
    }

    if (_baseRoutine != null && _baseRoutine!.isEmpty) {
      emit(RoutineLoaded(event.date, const []));
      return;
    }

    final logsResult = await getLogsByDate(event.date);

    logsResult.fold((failure) => emit(RoutineError(failure.message)), (logs) {
      final List<DailyStep> mergedSteps = _baseRoutine!.map((baseStep) {
        final parts = baseStep.id.split('_');
        final careId = int.parse(parts[0]);
        final period = parts[1];

        final isDone = logs.any(
          (log) =>
              log.careId == careId && log.period == period && log.isCompleted,
        );
        return baseStep.copyWith(isCompleted: isDone);
      }).toList();

      _completionCache[dateKey] = mergedSteps;
      emit(RoutineLoaded(event.date, mergedSteps));

      _updateReminders(event.date, mergedSteps);
    });
  }

  Future<void> _onToggleStep(
    ToggleStepStatus event,
    Emitter<DailyRoutineState> emit,
  ) async {
    if (state is! RoutineLoaded) return;
    final currentState = state as RoutineLoaded;
    final dateKey = _formatDateKey(currentState.selectedDate);

    final parts = event.stepId.split('_');
    final careId = int.parse(parts[0]);
    final period = parts[1];

    final stepToToggle = currentState.steps.firstWhere(
      (s) => s.id == event.stepId,
    );
    final newStatus = !stepToToggle.isCompleted;

    final updatedSteps = currentState.steps.map((step) {
      return step.id == event.stepId
          ? step.copyWith(isCompleted: newStatus)
          : step;
    }).toList();

    _completionCache[dateKey] = updatedSteps;
    emit(RoutineLoaded(currentState.selectedDate, updatedSteps));

    _updateReminders(currentState.selectedDate, updatedSteps);

    final result = await toggleRoutineLog(
      careId,
      currentState.selectedDate,
      period,
      newStatus,
    );

    result.fold((failure) {
      final revertedSteps = currentState.steps.map((step) {
        return step.id == event.stepId
            ? step.copyWith(isCompleted: !newStatus)
            : step;
      }).toList();
      _completionCache[dateKey] = revertedSteps;
      emit(RoutineLoaded(currentState.selectedDate, revertedSteps));

      _updateReminders(currentState.selectedDate, revertedSteps);
    }, (_) => null);
  }
}
