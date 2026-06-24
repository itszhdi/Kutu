part of 'daily_routine_bloc.dart';

abstract class DailyRoutineEvent extends Equatable {
  const DailyRoutineEvent();

  @override
  List<Object?> get props => [];
}

class LoadRoutine extends DailyRoutineEvent {
  final DateTime date;
  const LoadRoutine(this.date);

  @override
  List<Object?> get props => [date];
}

class ToggleStepStatus extends DailyRoutineEvent {
  final String stepId;
  const ToggleStepStatus(this.stepId);

  @override
  List<Object?> get props => [stepId];
}

class ClearRoutineCache extends DailyRoutineEvent {}
