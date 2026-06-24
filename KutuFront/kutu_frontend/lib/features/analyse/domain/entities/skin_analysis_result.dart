import 'package:equatable/equatable.dart';

class SkinIssueScore extends Equatable {
  final String name;
  final int score;

  const SkinIssueScore({required this.name, required this.score});

  factory SkinIssueScore.fromJson(Map<String, dynamic> json) {
    try {
      return SkinIssueScore(
        name: json['name'].toString(),
        score: (json['score'] as num).toInt(),
      );
    } catch (e) {
      print("Ошибка парсинга SkinIssueScore: $json -> $e");
      rethrow;
    }
  }

  @override
  List<Object?> get props => [name, score];
}

class SkinAnalysisResult extends Equatable {
  final int overallScore;
  final String skinType;
  final List<SkinIssueScore> strengths;
  final List<SkinIssueScore> concerns;

  const SkinAnalysisResult({
    required this.overallScore,
    required this.skinType,
    required this.strengths,
    required this.concerns,
  });

  factory SkinAnalysisResult.fromJson(Map<String, dynamic> json) {
    try {
      return SkinAnalysisResult(
        overallScore: (json['overall_score'] as num).toInt(),
        skinType: json['skin_type'].toString(),
        strengths:
            (json['strengths'] as List<dynamic>?)
                ?.map((e) => SkinIssueScore.fromJson(e as Map<String, dynamic>))
                .toList() ??
            [],
        concerns:
            (json['concerns'] as List<dynamic>?)
                ?.map((e) => SkinIssueScore.fromJson(e as Map<String, dynamic>))
                .toList() ??
            [],
      );
    } catch (e) {
      print("CRITICAL ERROR: Ошибка парсинга SkinAnalysisResult: $e");
      print("JSON был: $json");
      rethrow;
    }
  }

  @override
  List<Object?> get props => [overallScore, skinType, strengths, concerns];
}

class PhotoUploadResponse {
  final String avatarPath;
  final SkinAnalysisResult analysis;

  PhotoUploadResponse({required this.avatarPath, required this.analysis});
}
