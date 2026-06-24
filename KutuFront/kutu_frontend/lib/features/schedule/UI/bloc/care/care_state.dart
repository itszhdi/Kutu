part of 'care_bloc.dart';

abstract class CareState extends Equatable {
  const CareState();

  @override
  List<Object?> get props => [];
}

class CareInitial extends CareState {}

class CareLoading extends CareState {}

class CareLoaded extends CareState {
  final List<CareItemEntity> careItems;
  const CareLoaded(this.careItems);

  @override
  List<Object?> get props => [careItems];
}

class CareError extends CareState {
  final String message;
  const CareError(this.message);

  @override
  List<Object?> get props => [message];
}

class CareSaving extends CareState {}

class CareSaveSuccess extends CareState {}

class CareSaveError extends CareState {
  final String message;
  const CareSaveError(this.message);

  @override
  List<Object?> get props => [message];
}

class DailyTipsLoading extends CareState {}

class DailyTipsLoaded extends CareState {
  final DailyTipsResponseModel tipsData;
  const DailyTipsLoaded(this.tipsData);

  @override
  List<Object?> get props => [tipsData];
}

class DailyTipsError extends CareState {
  final String message;
  const DailyTipsError(this.message);

  @override
  List<Object?> get props => [message];
}

class CareAddSuccess extends CareState {}

class CareDeleteSuccess extends CareState {}

class CareNeedsReplacement extends CareState {
  final String message;
  final bool isCategoryLimit;
  final List<CareItemEntity> items;

  const CareNeedsReplacement({
    required this.message,
    required this.isCategoryLimit,
    required this.items,
  });

  @override
  List<Object?> get props => [message, isCategoryLimit, items];
}

class CareAddError extends CareState {
  final String message;
  const CareAddError(this.message);

  @override
  List<Object?> get props => [message];
}

class CareHasConflict extends CareState {
  final String message;
  final List<String> conflictingProductNames;
  final List<CareItemEntity> currentCareItems;
  final int? pendingCosmeticId;
  final int? pendingUserCosmeticId;

  const CareHasConflict({
    required this.message,
    required this.conflictingProductNames,
    required this.currentCareItems,
    this.pendingCosmeticId,
    this.pendingUserCosmeticId,
  });

  @override
  List<Object?> get props => [
    message,
    conflictingProductNames,
    currentCareItems,
    pendingCosmeticId,
    pendingUserCosmeticId,
  ];
}
