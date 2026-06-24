import 'package:flutter/material.dart';
import 'package:kutu_frontend/features/analyse/domain/entities/skin_analysis_result.dart';
import 'package:kutu_frontend/features/analyse/UI/view/report_view.dart';
import 'package:kutu_frontend/generated/l10n.dart';
import 'package:kutu_frontend/shared/widgets/app_bar.dart';
import 'package:kutu_frontend/shared/widgets/main_button.dart';

class ScanChoiceView extends StatelessWidget {
  final SkinAnalysisResult analysis;
  final VoidCallback onWeeklyScan;
  final VoidCallback onNewCare;

  const ScanChoiceView({
    super.key,
    required this.analysis,
    required this.onWeeklyScan,
    required this.onNewCare,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: colors.surface,
      appBar: const CustomAppBar(),
      body: Column(
        children: [
          LinearProgressIndicator(
            value: analysis.overallScore / 100.0,
            backgroundColor: colors.onSurface.withOpacity(0.1),
            color: colors.primary,
            minHeight: 6,
          ),

          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AnalysisOverallScoreSection(score: analysis.overallScore),
                  const SizedBox(height: 16),

                  Row(
                    children: [
                      Expanded(
                        child: AnalysisQuickInfoCard(
                          title: S.of(context).skinTypeLabel,
                          value: SkinAnalysisHelper.translateSkinType(
                            context,
                            analysis.skinType,
                          ),
                          icon: Icons.fingerprint,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  if (analysis.strengths.isNotEmpty) ...[
                    AnalysisSectionTitle(title: S.of(context).strengthsLabel),
                    const SizedBox(height: 16),
                    AnalysisMetricsGrid(
                      metrics: analysis.strengths,
                      color: colors.primary,
                    ),
                    const SizedBox(height: 8),
                  ],

                  if (analysis.concerns.isNotEmpty) ...[
                    AnalysisSectionTitle(
                      title: S.of(context).concernZonesLabel,
                    ),
                    const SizedBox(height: 16),
                    AnalysisMetricsGrid(
                      metrics: analysis.concerns,
                      color: colors.error,
                    ),
                    const SizedBox(height: 16),
                  ],
                ],
              ),
            ),
          ),

          Container(
            padding: const EdgeInsets.fromLTRB(20, 10, 20, 30),
            decoration: BoxDecoration(
              color: colors.surface,
              boxShadow: [
                BoxShadow(
                  color: colors.onSurface.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, -5),
                ),
              ],
            ),
            child: SafeArea(
              top: false,
              child: Column(
                children: [
                  MainButton(
                    text: S.of(context).newCareButton,
                    onPressed: onNewCare,
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton(
                      onPressed: onWeeklyScan,
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        side: BorderSide(color: colors.onSurface, width: 1.5),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(5),
                        ),
                      ),
                      child: Text(
                        S.of(context).weeklyScanButton,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: colors.onSurface,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
