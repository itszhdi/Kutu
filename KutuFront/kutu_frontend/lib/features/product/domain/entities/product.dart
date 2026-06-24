import 'package:equatable/equatable.dart';

class Product extends Equatable {
  final int cosmeticId;
  final String productName;
  final String? composition;
  final String? description;
  final String? usage;
  final String? purpose;
  final String price;
  final int? volume;
  final int? age;
  final String photo;
  final String category;
  final String type;
  final String brand;
  final int brandId;
  final String? brandCountry;
  final double rating;
  final bool isUserProduct;

  const Product({
    required this.cosmeticId,
    required this.productName,
    this.composition,
    this.description,
    this.usage,
    this.purpose,
    required this.price,
    this.age,
    this.volume,
    required this.photo,
    required this.category,
    required this.type,
    required this.brand,
    required this.brandId,
    this.brandCountry,
    this.rating = 0.0,
    this.isUserProduct = false,
  });

  @override
  List<Object?> get props => [
    cosmeticId,
    productName,
    composition,
    description,
    usage,
    purpose,
    price,
    volume,
    age,
    photo,
    category,
    type,
    brand,
    brandId,
    brandCountry,
    rating,
    isUserProduct,
  ];
}
