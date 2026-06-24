import 'dart:io';
import 'package:equatable/equatable.dart';

class CreateUserCosmeticParams extends Equatable {
  final String productName;
  final String? composition;
  final String? brand;
  final int categoryId;
  final int typeId;
  final File? photo;

  const CreateUserCosmeticParams({
    required this.productName,
    this.composition,
    this.brand,
    required this.categoryId,
    required this.typeId,
    this.photo,
  });

  @override
  List<Object?> get props => [
    productName,
    composition,
    brand,
    categoryId,
    typeId,
    photo,
  ];
}
