part of 'statistic_bloc.dart';

abstract class StatisticsEvent extends Equatable {
  const StatisticsEvent();

  @override
  List<Object?> get props => [];
}

class StatisticsLoadRequested extends StatisticsEvent {
  const StatisticsLoadRequested();
}

class StatisticsRefreshRequested extends StatisticsEvent {
  const StatisticsRefreshRequested();
}
