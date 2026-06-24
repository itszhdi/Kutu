part of 'account_bloc.dart';

abstract class AccountEvent extends Equatable {
  const AccountEvent();

  @override
  List<Object?> get props => [];
}

class AccountDataFetched extends AccountEvent {}

class AccountInfoUpdated extends AccountEvent {
  final String? username;
  final DateTime? birthDate;
  final String? sex;

  const AccountInfoUpdated({this.username, this.birthDate, this.sex});

  @override
  List<Object?> get props => [username, birthDate, sex];
}

class AccountEmailUpdated extends AccountEvent {
  final String newEmail;

  const AccountEmailUpdated(this.newEmail);

  @override
  List<Object?> get props => [newEmail];
}

class AccountPasswordUpdated extends AccountEvent {
  final String oldPassword;
  final String newPassword;

  const AccountPasswordUpdated({
    required this.oldPassword,
    required this.newPassword,
  });

  @override
  List<Object?> get props => [oldPassword, newPassword];
}

class AccountDeleted extends AccountEvent {}

class AccountPhotoUpdated extends AccountEvent {
  final File imageFile;

  const AccountPhotoUpdated(this.imageFile);

  @override
  List<Object?> get props => [imageFile];
}
