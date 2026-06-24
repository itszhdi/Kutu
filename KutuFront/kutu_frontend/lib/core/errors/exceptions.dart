class ServerException implements Exception {
  final String message;
  ServerException(this.message);

  @override
  String toString() => message;
}

class CacheException implements Exception {}

class ReplaceCategoryException extends ServerException {
  ReplaceCategoryException(super.message);
}

class ReplaceMaxException extends ServerException {
  ReplaceMaxException(super.message);
}

class ConflictException extends ServerException {
  final List<String> conflictingProducts;
  ConflictException(super.message, {required this.conflictingProducts});
}
