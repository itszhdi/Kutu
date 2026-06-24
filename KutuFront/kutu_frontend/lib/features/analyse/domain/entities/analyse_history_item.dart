// lib/features/analyse/domain/entities/analyse_history_item.dart
import 'package:kutu_frontend/features/product/domain/entities/product.dart';

class AnalyseHistoryItem {
  final int analyseId;
  final DateTime createdAt;
  final int overallScore;
  final String skinTypeMl;
  final List<String> selectedSkinConditions;
  final Map<String, dynamic> mlResult;
  final List<CareHistoryItem> care;

  AnalyseHistoryItem({
    required this.analyseId,
    required this.createdAt,
    required this.overallScore,
    required this.skinTypeMl,
    required this.selectedSkinConditions,
    required this.mlResult,
    required this.care,
  });
}

class CareHistoryItem {
  final int careId;
  final int step;
  final String period;
  final DateTime startUsage;
  final Product product;

  CareHistoryItem({
    required this.careId,
    required this.step,
    required this.period,
    required this.startUsage,
    required this.product,
  });
}
