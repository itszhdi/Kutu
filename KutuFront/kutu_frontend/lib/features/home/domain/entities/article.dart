import 'package:equatable/equatable.dart';

class ArticleEntity extends Equatable {
  final int id;
  final String title;
  final String text;
  final String imageUrl;

  const ArticleEntity({
    required this.id,
    required this.title,
    required this.text,
    required this.imageUrl,
  });

  @override
  List<Object?> get props => [id, title, text, imageUrl];
}
