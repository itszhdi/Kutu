part of 'account_bloc.dart';

enum AccountAction {
  none,
  fetch,
  updateInfo,
  updateEmail,
  changePassword,
  delete,
  updatePhoto,
}

enum AccountStatus { initial, loading, success, failure, actionSuccess }

class AccountState extends Equatable {
  final AccountStatus status;
  final UserEntity? user;
  final String? errorMessage;
  final String? actionMessage;
  final AccountAction lastAction;
  final SkinAnalysisResult? analysisResult;

  const AccountState({
    this.status = AccountStatus.initial,
    this.user,
    this.errorMessage,
    this.actionMessage,
    this.analysisResult,
    this.lastAction = AccountAction.none,
  });

  AccountState copyWith({
    AccountStatus? status,
    UserEntity? user,
    String? errorMessage,
    String? actionMessage,
    AccountAction? lastAction,
    SkinAnalysisResult? analysisResult,
  }) {
    return AccountState(
      status: status ?? this.status,
      user: user ?? this.user,
      errorMessage: errorMessage,
      actionMessage: actionMessage,
      lastAction: lastAction ?? this.lastAction,
      analysisResult: analysisResult ?? this.analysisResult,
    );
  }

  @override
  List<Object?> get props => [
    status,
    user,
    errorMessage,
    actionMessage,
    lastAction,
    analysisResult,
  ];
}
