import 'package:equatable/equatable.dart';

class Shop extends Equatable {
  final int shopId;
  final String shopName;
  final String link;
  final int cosmeticId;

  const Shop({
    required this.shopId,
    required this.shopName,
    required this.link,
    required this.cosmeticId,
  });

  @override
  List<Object?> get props => [shopId, shopName, link, cosmeticId];
}
