import 'package:equatable/equatable.dart';

/// Базовый класс для всех ошибок, которые доходят до UI
abstract class Failure extends Equatable {
  final String message;

  const Failure(this.message);

  @override
  List<Object> get props => [message];
}

/// Ошибка сервера (нет интернета, 500, 404 и т.д.)
class ServerFailure extends Failure {
  const ServerFailure([String message = 'Произошла ошибка сервера'])
    : super(message);
}

/// Ошибка кэша (не удалось сохранить или прочитать данные локально)
class CacheFailure extends Failure {
  const CacheFailure([String message = 'Ошибка кэширования']) : super(message);
}

class ReplaceCategoryFailure extends Failure {
  const ReplaceCategoryFailure(super.message);
}

class ReplaceMaxFailure extends Failure {
  const ReplaceMaxFailure(super.message);
}

class ConflictFailure extends Failure {
  final List<String> conflictingProducts;
  const ConflictFailure(super.message, {required this.conflictingProducts});

  @override
  List<Object> get props => [message, conflictingProducts];
}
