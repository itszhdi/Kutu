import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:kutu_frontend/features/analyse/UI/view/scan_choice_view.dart';
import 'package:kutu_frontend/features/analyse/domain/entities/skin_analysis_result.dart';

class ScanChoicePage extends StatelessWidget {
  final SkinAnalysisResult analysisResult;

  const ScanChoicePage({super.key, required this.analysisResult});

  @override
  Widget build(BuildContext context) {
    return ScanChoiceView(
      analysis: analysisResult,
      onWeeklyScan: () => context.go('/scan/weekly-done'),
      onNewCare: () => context.pushNamed('scan-recommendations'),
    );
  }
}
