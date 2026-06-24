part of 'user_cosmetic_bloc.dart';

abstract class UserCosmeticEvent extends Equatable {
  const UserCosmeticEvent();

  @override
  List<Object?> get props => [];
}

class LoadFormDataEvent extends UserCosmeticEvent {
  const LoadFormDataEvent();
}

class CreateUserCosmeticEvent extends UserCosmeticEvent {
  final CreateUserCosmeticParams params;

  const CreateUserCosmeticEvent(this.params);

  @override
  List<Object?> get props => [params];
}

class ProcessOcrEvent extends UserCosmeticEvent {
  final String imagePath;

  const ProcessOcrEvent(this.imagePath);

  @override
  List<Object?> get props => [imagePath];
}
