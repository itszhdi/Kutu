import 'package:kutu_frontend/core/utils/app_constans.dart';
import '../../domain/entities/review_entity.dart';

class ReviewModel extends ReviewEntity {
  const ReviewModel({
    required super.id,
    required super.cosmeticId,
    required super.userName,
    required super.date,
    required super.rating,
    required super.rawDate,
    required super.text,
    required super.images,
    super.cosmeticName,
  });

  factory ReviewModel.fromJson(Map<String, dynamic> json) {
    List<String> parsedImages = [];

    if (json['photos'] != null) {
      final photosData = json['photos'];
      List<dynamic> rawPaths = [];

      if (photosData is Map<String, dynamic>) {
        if (photosData.containsKey('paths')) {
          rawPaths = photosData['paths'] ?? [];
        } else if (photosData.containsKey('images')) {
          rawPaths = photosData['images'] ?? [];
        }
      } else if (photosData is List) {
        rawPaths = photosData;
      }

      parsedImages = rawPaths.map((e) {
        final path = e.toString();
        if (path.startsWith('http')) return buildStaticUrl(path);

        String cleanPath = path.startsWith('/') ? path.substring(1) : path;
        if (!cleanPath.startsWith('static/')) {
          cleanPath = 'static/$cleanPath';
        }
        return buildStaticUrl('/$cleanPath');
      }).toList();
    }

    DateTime parsedDate = DateTime.now();

    if (json['review_date'] != null) {
      try {
        parsedDate = DateTime.parse(json['review_date'].toString());
      } catch (_) {}
    }

    return ReviewModel(
      id: json['review_id'] ?? 0,
      cosmeticId: json['cosmetic_id'] ?? 0,
      cosmeticName: json['cosmetic_name'],
      userName: json['username'] ?? 'Аноним',
      date: '',
      rawDate: parsedDate,
      rating: json['mark'] ?? 0,
      text: json['review'] ?? '',
      images: parsedImages,
    );
  }
}
