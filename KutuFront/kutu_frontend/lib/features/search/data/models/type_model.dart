class SkinTypeModel {
  final int id;
  final String name;
  final String? photo;

  SkinTypeModel({required this.id, required this.name, required this.photo});

  factory SkinTypeModel.fromJson(Map<String, dynamic> json) {
    return SkinTypeModel(
      id: json['skin_id'],
      name: json['skin_name'] ?? json['name'],
      photo: json['photo'],
    );
  }
}
