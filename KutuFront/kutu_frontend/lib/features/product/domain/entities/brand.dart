import 'package:equatable/equatable.dart';

class Brand extends Equatable {
  final int brandId;
  final String brandName;
  final String country;
  final String? address;
  final String? description;

  const Brand({
    required this.brandId,
    required this.brandName,
    required this.country,
    this.address,
    this.description,
  });

  @override
  List<Object?> get props => [brandId, brandName, country, address, description];
}
