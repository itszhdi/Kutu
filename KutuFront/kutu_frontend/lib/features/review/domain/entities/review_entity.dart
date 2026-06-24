import 'package:equatable/equatable.dart';

class ReviewEntity extends Equatable {
  final int id;
  final int cosmeticId;
  final String? cosmeticName;
  final String userName;
  final String date;
  final DateTime rawDate;
  final int rating;
  final String text;
  final List<String> images;

  const ReviewEntity({
    required this.id,
    required this.cosmeticId,
    this.cosmeticName,
    required this.userName,
    required this.date,
    required this.rawDate,
    required this.rating,
    required this.text,
    required this.images,
  });

  @override
  List<Object?> get props => [
    id,
    cosmeticId,
    userName,
    date,
    rawDate,
    rating,
    text,
    images,
  ];
}
