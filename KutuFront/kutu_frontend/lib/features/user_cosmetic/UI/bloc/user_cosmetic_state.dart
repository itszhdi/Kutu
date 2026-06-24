part of 'user_cosmetic_bloc.dart';

abstract class UserCosmeticState extends Equatable {
  const UserCosmeticState();

  @override
  List<Object?> get props => [];
}

class UserCosmeticInitial extends UserCosmeticState {
  const UserCosmeticInitial();
}

class FormDataLoading extends UserCosmeticState {
  const FormDataLoading();
}

class FormDataLoaded extends UserCosmeticState {
  final List<CategoryModel> categories;
  final List<CosmeticTypeModel> types;

  const FormDataLoaded({required this.categories, required this.types});

  @override
  List<Object?> get props => [categories, types];
}

class FormDataError extends UserCosmeticState {
  final String message;

  const FormDataError(this.message);

  @override
  List<Object?> get props => [message];
}

class UserCosmeticCreating extends UserCosmeticState {
  const UserCosmeticCreating();
}

class UserCosmeticCreated extends UserCosmeticState {
  final Product product;

  const UserCosmeticCreated(this.product);

  @override
  List<Object?> get props => [product];
}

class UserCosmeticCreateError extends UserCosmeticState {
  final String message;

  const UserCosmeticCreateError(this.message);

  @override
  List<Object?> get props => [message];
}

class OcrProcessing extends UserCosmeticState {
  const OcrProcessing();
}

class OcrResult extends UserCosmeticState {
  final String text;

  const OcrResult(this.text);

  @override
  List<Object?> get props => [text];
}

class OcrError extends UserCosmeticState {
  final String message;

  const OcrError(this.message);

  @override
  List<Object?> get props => [message];
}
