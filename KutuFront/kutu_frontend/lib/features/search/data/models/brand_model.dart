class BrandModel {
  final int id;
  final String name;
  BrandModel({required this.id, required this.name});
  factory BrandModel.fromJson(Map<String, dynamic> json) =>
      BrandModel(id: json['brand_id'], name: json['brand_name']);
}
