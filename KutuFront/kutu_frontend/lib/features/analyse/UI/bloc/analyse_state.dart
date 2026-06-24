part of 'analyse_bloc.dart';

abstract class AnalyseState {}

class AnalyseInitial extends AnalyseState {}

class AnalyseLoading extends AnalyseState {}

class AnalyseSuccess extends AnalyseState {}

class AnalyseFailure extends AnalyseState {
  final String message;
  AnalyseFailure(this.message);
}

class SkinTypesLoaded extends AnalyseState {
  final List<SkinTypeModel> skinTypes;
  SkinTypesLoaded(this.skinTypes);
}

class AnalyseHistoryLoaded extends AnalyseState {
  final List<AnalyseHistoryItem> history;
  AnalyseHistoryLoaded(this.history);
}
