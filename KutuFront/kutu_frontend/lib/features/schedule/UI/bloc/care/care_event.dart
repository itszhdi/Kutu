part of 'care_bloc.dart';

abstract class CareEvent extends Equatable {
  const CareEvent();

  @override
  List<Object?> get props => [];
}

class LoadMyCareEvent extends CareEvent {}

class SaveCareRoutineEvent extends CareEvent {
  final Map<int, Set<String>> selectedProducts;
  const SaveCareRoutineEvent(this.selectedProducts);

  @override
  List<Object?> get props => [selectedProducts];
}

class DeleteCareItemEvent extends CareEvent {
  final int careId;
  const DeleteCareItemEvent(this.careId);

  @override
  List<Object?> get props => [careId];
}

class ClearCareCache extends CareEvent {}

class LoadDailyTipsEvent extends CareEvent {
  final double? lat;
  final double? lon;

  const LoadDailyTipsEvent({this.lat, this.lon});

  @override
  List<Object?> get props => [lat, lon];
}

class AddCareItemEvent extends CareEvent {
  final int cosmeticId;
  final int? replaceCareId;

  const AddCareItemEvent({required this.cosmeticId, this.replaceCareId});

  @override
  List<Object?> get props => [cosmeticId, replaceCareId];
}

class AddUserCosmeticToCareEvent extends CareEvent {
  final int userCosmeticId;
  final int? replaceCareId;

  const AddUserCosmeticToCareEvent({
    required this.userCosmeticId,
    this.replaceCareId,
  });

  @override
  List<Object?> get props => [userCosmeticId, replaceCareId];
}

class DeleteConflictingAndAddEvent extends CareEvent {
  final List<int> conflictingCareIds;
  final int? cosmeticId;
  final int? userCosmeticId;

  const DeleteConflictingAndAddEvent({
    required this.conflictingCareIds,
    this.cosmeticId,
    this.userCosmeticId,
  });

  @override
  List<Object?> get props => [conflictingCareIds, cosmeticId, userCosmeticId];
}
