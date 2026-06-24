class CategoryModel {
  final int id;
  final String name;
  CategoryModel({required this.id, required this.name});

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    final rawId = json['category_id'];
    final int parsedId = rawId is int
        ? rawId
        : rawId is num
            ? rawId.toInt()
            : int.tryParse(rawId?.toString() ?? '') ?? 0;
    return CategoryModel(
      id: parsedId,
      name: (json['category_name'] ?? '').toString(),
    );
  }
}
