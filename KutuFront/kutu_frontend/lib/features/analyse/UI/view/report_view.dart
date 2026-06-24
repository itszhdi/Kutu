import 'package:flutter/material.dart';
import 'package:kutu_frontend/features/analyse/domain/entities/skin_analysis_result.dart';
import 'package:kutu_frontend/generated/l10n.dart';
import 'package:kutu_frontend/shared/widgets/app_bar.dart';
import 'package:kutu_frontend/shared/widgets/main_button.dart';

class SkinAnalysisReportView extends StatelessWidget {
  final SkinAnalysisResult analysis;
  final VoidCallback onGetCarePressed;
  final String buttonLabel;

  const SkinAnalysisReportView({
    super.key,
    required this.analysis,
    required this.onGetCarePressed,
    required this.buttonLabel,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: colors.surface,
      appBar: LayerAppBar(title: S.of(context).analysisResultsTitle),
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
                  const SizedBox(height: 24),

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
                  const SizedBox(height: 32),

                  // Сильные стороны
                  if (analysis.strengths.isNotEmpty) ...[
                    AnalysisSectionTitle(title: S.of(context).strengthsLabel),
                    const SizedBox(height: 20),
                    AnalysisMetricsGrid(
                      metrics: analysis.strengths,
                      color: colors.primary,
                    ),
                    const SizedBox(height: 32),
                  ],

                  // Зоны внимания
                  if (analysis.concerns.isNotEmpty) ...[
                    AnalysisSectionTitle(
                      title: S.of(context).concernZonesLabel,
                    ),
                    const SizedBox(height: 20),
                    AnalysisMetricsGrid(
                      metrics: analysis.concerns,
                      color: colors.error,
                    ),
                    const SizedBox(height: 40),
                  ],
                ],
              ),
            ),
          ),

          _BottomAction(
            onGetCarePressed: onGetCarePressed,
            buttonLabel: buttonLabel,
          ),
        ],
      ),
    );
  }
}

class AnalysisOverallScoreSection extends StatelessWidget {
  final int score;
  const AnalysisOverallScoreSection({super.key, required this.score});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final isGood = score >= 80;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RichText(
          text: TextSpan(
            text: S.of(context).overallScoreLabel,
            style: TextStyle(color: colors.onSurface, fontSize: 16),
            children: [
              TextSpan(
                text: '$score/100',
                style: TextStyle(
                  color: colors.onSurface,
                  fontWeight: FontWeight.bold,
                  fontSize: 22,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        Text(
          isGood
              ? S.of(context).skinExcellentMessage
              : S.of(context).skinNeedsAttentionMessage,
          style: TextStyle(fontSize: 14, color: colors.onSurface, height: 1.4),
        ),
      ],
    );
  }
}

class AnalysisQuickInfoCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;

  const AnalysisQuickInfoCard({
    super.key,
    required this.title,
    required this.value,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: colors.onSurface.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: colors.onSurface.withOpacity(0.5)),
          const SizedBox(height: 8),
          Text(title, style: TextStyle(fontSize: 12, color: colors.outline)),
          const SizedBox(height: 4),
          Text(
            value,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: colors.onSurface,
            ),
          ),
        ],
      ),
    );
  }
}

class AnalysisSectionTitle extends StatelessWidget {
  final String title;
  const AnalysisSectionTitle({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
        color: Theme.of(context).colorScheme.onSurface,
      ),
    );
  }
}

class AnalysisMetricsGrid extends StatelessWidget {
  final List<SkinIssueScore> metrics;
  final Color color;

  const AnalysisMetricsGrid({
    super.key,
    required this.metrics,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      padding: EdgeInsets.zero,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,

        childAspectRatio: 1.0,
        crossAxisSpacing: 10,
        mainAxisSpacing: 0,
      ),
      itemCount: metrics.length,
      itemBuilder: (context, index) {
        final item = metrics[index];

        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  width: 50,
                  height: 50,
                  child: CircularProgressIndicator(
                    value: item.score / 100,
                    strokeWidth: 4,
                    backgroundColor: color.withOpacity(0.1),
                    valueColor: AlwaysStoppedAnimation<Color>(color),
                  ),
                ),
                Text(
                  '${item.score}',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                    color: color,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              SkinAnalysisHelper.translateIssueName(context, item.name),
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 12,
                height: 1.1,
                color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _BottomAction extends StatelessWidget {
  final VoidCallback onGetCarePressed;
  final String buttonLabel;
  const _BottomAction({
    required this.onGetCarePressed,
    required this.buttonLabel,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Container(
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
        child: MainButton(text: buttonLabel, onPressed: onGetCarePressed),
      ),
    );
  }
}

class SkinAnalysisHelper {
  static String translateSkinType(BuildContext context, String type) {
    final s = S.of(context);
    switch (type.toLowerCase()) {
      case 'dry':
        return s.skinTypeDry;
      case 'oily':
        return s.skinTypeOily;
      case 'normal':
        return s.skinTypeNormal;
      case 'sensitive':
        return s.skinTypeSensitive;
      case 'combination':
        return s.skinTypeCombination;
      default:
        return type;
    }
  }

  static String translateIssueName(BuildContext context, String issueName) {
    final s = S.of(context);
    switch (issueName.toLowerCase()) {
      case 'acne':
        return s.issueAcne;
      case 'bags':
        return s.issueBags;
      case 'redness':
        return s.issueRedness;
      case 'wrinkles':
        return s.issueWrinkles;
      case 'spots':
      case 'pigmentation':
        return s.issuePigmentation;
      case 'scar':
      case 'scars':
        return s.issueScars;
      case 'dark_circles':
        return s.issueDarkCircles;
      case 'pores':
        return s.issuePores;
      case 'even tone':
        return s.strengthEvenTone;
      case 'clear skin':
        return s.strengthClearSkin;
      case 'smooth texture':
        return s.strengthSmoothTexture;
      case 'youthful skin':
        return s.strengthYouthfulSkin;
      case 'hydrated skin':
        return s.strengthHydratedSkin;
      default:
        return issueName;
    }
  }
}
