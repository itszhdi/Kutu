class LikeStatusModel {
  final bool isLiked;
  final String message;

  LikeStatusModel({required this.isLiked, required this.message});

  factory LikeStatusModel.fromJson(Map<String, dynamic> json) {
    return LikeStatusModel(
      isLiked: json['is_liked'] ?? false,
      message: json['message'] ?? '',
    );
  }
}
