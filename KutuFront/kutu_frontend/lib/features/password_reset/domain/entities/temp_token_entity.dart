class TempTokenEntity {
  final String token;

  const TempTokenEntity({required this.token});

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is TempTokenEntity && other.token == token;
  }

  @override
  int get hashCode => token.hashCode;
}
