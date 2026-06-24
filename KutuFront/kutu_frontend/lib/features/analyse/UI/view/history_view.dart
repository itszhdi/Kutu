import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:kutu_frontend/features/analyse/UI/bloc/analyse_bloc.dart';
import 'package:kutu_frontend/features/analyse/UI/view/report_view.dart';
import 'package:kutu_frontend/features/analyse/domain/entities/analyse_history_item.dart';
import 'package:kutu_frontend/features/product/UI/widgets/product_carousel.dart';
import 'package:kutu_frontend/generated/l10n.dart';
import 'package:kutu_frontend/shared/widgets/app_bar.dart';

class HistoryView extends StatelessWidget {
  const HistoryView({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: colors.surface,
      appBar: LayerAppBar(title: S.of(context).historyScanningTitle),
      body: BlocBuilder<AnalyseBloc, AnalyseState>(
        builder: (context, state) {
          if (state is AnalyseLoading) {
            return Center(
              child: CircularProgressIndicator(color: colors.onSurface),
            );
          }
          if (state is AnalyseHistoryLoaded) {
            if (state.history.isEmpty) return const _EmptyHistoryPlaceholder();
            return ListView.builder(
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
              itemCount: state.history.length,
              itemBuilder: (_, i) => HistoryCard(item: state.history[i]),
            );
          }
          if (state is AnalyseFailure) {
            return _ErrorStateView(message: state.message);
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}

class HistoryCard extends StatelessWidget {
  final AnalyseHistoryItem item;
  const HistoryCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final locale = Localizations.localeOf(context).languageCode;
    final dateStr = DateFormat(
      'd MMMM yyyy, HH:mm',
      locale,
    ).format(item.createdAt);

    final scoreColor = colors.primary;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(5),
        boxShadow: [
          BoxShadow(
            color: colors.onSurface.withOpacity(0.06),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          tilePadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          childrenPadding: EdgeInsets.zero,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
          collapsedShape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(5),
          ),
          leading: Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: scoreColor.withOpacity(0.15),
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                '${item.overallScore}',
                style: TextStyle(
                  color: scoreColor,
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
            ),
          ),
          title: Text(
            dateStr,
            style: TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 15,
              color: colors.onSurface,
            ),
          ),
          subtitle: Text(
            '${SkinAnalysisHelper.translateSkinType(context, item.skinTypeMl)} • '
            '${S.of(context).scoreLabel}: ${item.overallScore}',
            style: TextStyle(color: colors.outline, fontSize: 13),
          ),
          children: [_CardDetails(item: item)],
        ),
      ),
    );
  }
}

class _CardDetails extends StatelessWidget {
  final AnalyseHistoryItem item;
  const _CardDetails({required this.item});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final strengths = _parseMetrics(item.mlResult['strengths']);
    final concerns = _parseMetrics(item.mlResult['concerns']);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 16),

        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: _OverallScoreBlock(score: item.overallScore),
        ),
        const SizedBox(height: 20),

        if (item.selectedSkinConditions.isNotEmpty) ...[
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _SectionTitle(title: S.of(context).yourChoiceLabel),
                const SizedBox(height: 8),
                Text(
                  item.selectedSkinConditions.join(', '),
                  style: TextStyle(fontSize: 14, color: colors.onSurface),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
        ],

        if (strengths.isNotEmpty) ...[
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: _SectionTitle(title: S.of(context).strengthsLabel),
          ),
          const SizedBox(height: 12),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: _HistoryMetricsGrid(
              metrics: strengths,
              color: colors.primary,
            ),
          ),
          const SizedBox(height: 20),
        ],

        // Concerns
        if (concerns.isNotEmpty) ...[
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: _SectionTitle(title: S.of(context).concernZonesLabel),
          ),
          const SizedBox(height: 12),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: _HistoryMetricsGrid(metrics: concerns, color: colors.error),
          ),
          const SizedBox(height: 20),
        ],

        // Care carousel
        if (item.care.isNotEmpty) ...[
          ProductCarousel(
            title: S.of(context).careHistory,
            products: item.care.map((c) => c.product).toList(),
          ),
          const SizedBox(height: 16),
        ] else
          const SizedBox(height: 8),
      ],
    );
  }

  List<_Metric> _parseMetrics(dynamic raw) {
    if (raw is! List) return [];
    return raw
        .map<_Metric>(
          (e) => _Metric(
            name: (e['name'] ?? '').toString(),
            score: (e['score'] ?? 0) as int,
          ),
        )
        .toList();
  }
}

class _Metric {
  final String name;
  final int score;
  _Metric({required this.name, required this.score});
}

class _OverallScoreBlock extends StatelessWidget {
  final int score;
  const _OverallScoreBlock({required this.score});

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
            style: TextStyle(color: colors.onSurface, fontSize: 15),
            children: [
              TextSpan(
                text: '$score/100',
                style: TextStyle(
                  color: colors.onSurface,
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(6),
          child: LinearProgressIndicator(
            value: score / 100.0,
            minHeight: 6,
            backgroundColor: colors.onSurface.withOpacity(0.1),
            color: colors.primary,
          ),
        ),
        const SizedBox(height: 10),
        Text(
          isGood
              ? S.of(context).skinExcellentMessage
              : S.of(context).skinNeedsAttentionMessage,
          style: TextStyle(fontSize: 13, color: colors.onSurface, height: 1.4),
        ),
      ],
    );
  }
}

class _HistoryMetricsGrid extends StatelessWidget {
  final List<_Metric> metrics;
  final Color color;

  const _HistoryMetricsGrid({required this.metrics, required this.color});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        childAspectRatio: 0.85,
        crossAxisSpacing: 10,
        mainAxisSpacing: 8,
      ),
      itemCount: metrics.length,
      itemBuilder: (context, index) {
        final item = metrics[index];

        return Column(
          children: [
            Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  width: 55,
                  height: 55,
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
                    fontSize: 14,
                    color: color,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              SkinAnalysisHelper.translateIssueName(context, item.name),
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 11,
                color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;
  const _SectionTitle({required this.title});

  @override
  Widget build(BuildContext context) => Text(
    title,
    style: TextStyle(
      fontSize: 18,
      fontWeight: FontWeight.bold,
      color: Theme.of(context).colorScheme.onSurface,
    ),
  );
}

class _EmptyHistoryPlaceholder extends StatelessWidget {
  const _EmptyHistoryPlaceholder();

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.history_toggle_off, size: 64, color: colors.outline),
          const SizedBox(height: 16),
          Text(
            S.of(context).historyEmpty,
            style: TextStyle(color: colors.outline, fontSize: 16),
          ),
        ],
      ),
    );
  }
}

class _ErrorStateView extends StatelessWidget {
  final String message;
  const _ErrorStateView({required this.message});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Text(
          message,
          textAlign: TextAlign.center,
          style: TextStyle(color: colors.error),
        ),
      ),
    );
  }
}
