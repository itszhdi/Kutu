import 'package:kutu_frontend/features/analyse/domain/entities/analyse_history_item.dart';
import 'package:kutu_frontend/features/product/domain/entities/product.dart';

class AnalyseHistoryModel extends AnalyseHistoryItem {
  AnalyseHistoryModel({
    required super.analyseId,
    required super.createdAt,
    required super.overallScore,
    required super.skinTypeMl,
    required super.selectedSkinConditions,
    required super.mlResult,
    required super.care,
  });

  factory AnalyseHistoryModel.fromJson(
    Map<String, dynamic> json,
    Map<int, Product> productMap,
  ) {
    final careRaw = (json['care'] as List?) ?? [];
    return AnalyseHistoryModel(
      analyseId: json['analyse_id'],
      createdAt: DateTime.parse(json['created_at']),
      overallScore: json['overall_score'] ?? 0,
      skinTypeMl: json['skin_type_ml'] ?? 'Unknown',
      selectedSkinConditions: List<String>.from(
        json['selected_skin_conditions'] ?? [],
      ),
      mlResult: json['ml_result'] ?? {},
      care: careRaw.map((e) {
        final cosmetic = e['cosmetic'] as Map<String, dynamic>? ?? {};
        final cosmeticId = cosmetic['cosmetic_id'] as int;
        return CareHistoryItem(
          careId: e['care_id'] as int,
          step: e['step'] ?? 0,
          period: e['period'] ?? '',
          startUsage: DateTime.parse(e['start_usage']),
          product: productMap[cosmeticId]!,
        );
      }).toList(),
    );
  }
}
