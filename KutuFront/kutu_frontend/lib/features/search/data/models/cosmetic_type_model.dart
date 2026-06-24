class CosmeticTypeModel {
  final int id;
  final String name;

  CosmeticTypeModel({required this.id, required this.name});

  factory CosmeticTypeModel.fromJson(Map<String, dynamic> json) {
    final rawId = json['type_id'];
    final int parsedId = rawId is int
        ? rawId
        : rawId is num
            ? rawId.toInt()
            : int.tryParse(rawId?.toString() ?? '') ?? 0;
    return CosmeticTypeModel(
      id: parsedId,
      name: (json['type_name'] ?? '').toString(),
    );
  }
}
