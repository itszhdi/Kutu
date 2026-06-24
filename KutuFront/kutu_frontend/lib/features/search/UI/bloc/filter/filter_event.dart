part of 'filter_bloc.dart';

abstract class FilterEvent {}

class FilterLoadOptions extends FilterEvent {}

class FilterApplied extends FilterEvent {
  final FilterParamsModel params;
  FilterApplied(this.params);
}
