part of 'daily_routine_bloc.dart';

abstract class DailyRoutineState extends Equatable {
  const DailyRoutineState();

  @override
  List<Object?> get props => [];
}

class RoutineLoading extends DailyRoutineState {}

class RoutineError extends DailyRoutineState {
  final String message;
  const RoutineError(this.message);

  @override
  List<Object?> get props => [message];
}

class RoutineLoaded extends DailyRoutineState {
  final DateTime selectedDate;
  final List<DailyStep> steps;
  final int completedCount;

  RoutineLoaded(this.selectedDate, this.steps)
    : completedCount = steps.where((s) => s.isCompleted).length;

  @override
  List<Object?> get props => [selectedDate, steps, completedCount];
}
