part of 'statistic_bloc.dart';

abstract class StatisticsState extends Equatable {
  const StatisticsState();

  @override
  List<Object?> get props => [];

  get data => null;
}

class StatisticsInitial extends StatisticsState {
  const StatisticsInitial();
}

class StatisticsLoading extends StatisticsState {
  const StatisticsLoading();
}

class StatisticsPartialLoaded extends StatisticsState {
  final OverviewStats overview;
  const StatisticsPartialLoaded(this.overview);

  @override
  List<Object?> get props => [overview];
}

class StatisticsLoaded extends StatisticsState {
  final FullStatistics data;
  const StatisticsLoaded(this.data);

  @override
  List<Object?> get props => [data];
}

class StatisticsError extends StatisticsState {
  final String message;
  const StatisticsError(this.message);

  @override
  List<Object?> get props => [message];
}
