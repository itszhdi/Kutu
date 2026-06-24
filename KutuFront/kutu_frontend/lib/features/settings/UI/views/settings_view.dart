import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:kutu_frontend/features/product/UI/widgets/user_best_products.dart';
import 'package:kutu_frontend/features/settings/UI/bloc/statistics/statistic_bloc.dart';
import 'package:kutu_frontend/features/settings/UI/widgets/settings_list_tile.dart';
import 'package:kutu_frontend/features/settings/UI/widgets/stats_widgets.dart';
import 'package:kutu_frontend/features/settings/domain/entities/user_statistics.dart';
import 'package:kutu_frontend/generated/l10n.dart';
import 'package:kutu_frontend/shared/locale/locale_cubit.dart';
import 'package:kutu_frontend/shared/widgets/app_bar.dart';
import 'package:url_launcher/url_launcher.dart';

class SettingsView extends StatefulWidget {
  const SettingsView({super.key});

  @override
  State<SettingsView> createState() => _SettingsViewState();
}

class _SettingsViewState extends State<SettingsView> {
  @override
  void initState() {
    super.initState();
    context.read<StatisticsBloc>().add(StatisticsLoadRequested());
  }

  Future<void> _onRefresh() async {
    context.read<StatisticsBloc>().add(const StatisticsRefreshRequested());
    await context.read<StatisticsBloc>().stream.firstWhere(
      (s) => s is StatisticsLoaded || s is StatisticsError,
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<LocaleCubit, Locale>(
      listener: (context, _) {
        context.read<StatisticsBloc>().add(const StatisticsRefreshRequested());
      },
      child: Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      appBar: const CustomAppBar(),
      body: BlocBuilder<StatisticsBloc, StatisticsState>(
        builder: (context, state) {
          return RefreshIndicator(
            color: Theme.of(context).colorScheme.primary,
            onRefresh: _onRefresh,
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Прогресс кожи
                        if (state is StatisticsLoaded &&
                            state.data.progressTrend
                                    .map((p) => p.date.substring(0, 10))
                                    .toSet()
                                    .length >=
                                2) ...[
                          _SectionLabel(S.of(context).skinProgressTitle),
                          const SizedBox(height: 12),
                          _chartContainer(
                            context,
                            height: 310,
                            title: S.of(context).skinProgressTitle,
                            subtitle: S.of(context).ratingHistory,
                            child: ProgressLineChart(
                              data: state.data.progressTrend,
                            ),
                            footer: _SkinProgressInsight(
                              trend: state.data.progressTrend,
                            ),
                          ),
                          const SizedBox(height: 25),
                        ],

                        _SectionLabel(S.of(context).overallStatisticsTitle),
                        const SizedBox(height: 12),
                        _OverviewSection(state: state),
                        const SizedBox(height: 24),

                        const SizedBox(height: 12),
                        _DailySection(state: state),
                        const SizedBox(height: 24),

                        const SizedBox(height: 12),
                        _MonthlySection(state: state),
                        const SizedBox(height: 24),

                        const SizedBox(height: 12),
                        _PieSection(state: state),
                        const SizedBox(height: 24),
                      ],
                    ),
                  ),

                  const UserBestProductsSection(),
                  const SizedBox(height: 20),

                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 5, 16, 0),
                    child: SettingsGroup(
                      title: S.of(context).supportSection,
                      items: [
                        SettingsItem(
                          title: S.of(context).helpTitle,
                          leadingIcon: Icons.help_outline_rounded,
                          onTap: () => context.pushNamed('help'),
                        ),
                        SettingsItem(
                          title: S.of(context).privacyPolicyTitle,
                          leadingIcon: Icons.privacy_tip_outlined,
                          onTap: () => context.pushNamed(
                            'policy',
                            pathParameters: {
                              'lang': Localizations.localeOf(context).languageCode,
                            },
                            queryParameters: {
                              'title': S.of(context).privacyPolicyTitle,
                            },
                          ),
                        ),
                        SettingsItem(
                          title: S.of(context).contactUsTitle,
                          leadingIcon: Icons.headset_mic_outlined,
                          onTap: () async {
                            final subject = Uri.encodeComponent(
                              S.of(context).supportEmailSubject,
                            );
                            final Uri emailUri = Uri.parse(
                              'mailto:kutu.app.services@gmail.com?subject=$subject',
                            );
                            final noAppMsg = S.of(context).emailNoAppError;
                            final openErrMsg = S.of(context).emailOpenError;

                            try {
                              final launched = await launchUrl(emailUri);

                              if (!launched && context.mounted) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text(noAppMsg)),
                                );
                              }
                            } catch (e) {
                              if (context.mounted) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text(openErrMsg)),
                                );
                              }
                            }
                          },
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 115),
                ],
              ),
            ),
          );
        },
      ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Helpers
// ─────────────────────────────────────────────────────────────────────────────

BoxDecoration _cardDeco(BuildContext context) => BoxDecoration(
  color: Theme.of(context).colorScheme.surface,
  borderRadius: BorderRadius.circular(8),
  boxShadow: [
    BoxShadow(
      color: Theme.of(context).colorScheme.onSurface.withOpacity(0.05),
      blurRadius: 16,
      offset: const Offset(0, 4),
    ),
  ],
);

Widget _skeleton(BuildContext context, {double height = 200}) => Container(
  height: height,
  decoration: _cardDeco(context),
  child: Center(
    child: CircularProgressIndicator(
      strokeWidth: 2,
      color: Theme.of(context).colorScheme.primary,
    ),
  ),
);

Widget _empty(BuildContext context) => Container(
  height: 100,
  decoration: _cardDeco(context),
  alignment: Alignment.center,
  child: Column(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      Icon(
        Icons.bar_chart_outlined,
        color: Theme.of(context).colorScheme.outline.withOpacity(0.5),
        size: 28,
      ),
      const SizedBox(height: 6),
      Text(
        S.of(context).noDataLabel,
        style: TextStyle(
          color: Theme.of(context).colorScheme.outline,
          fontSize: 13,
        ),
      ),
    ],
  ),
);

Widget _chartContainer(
  BuildContext context, {
  required Widget child,
  String? title,
  String? subtitle,
  double height = 280,
  Widget? footer,
}) {
  final hasTitle = title != null;
  return Container(
    width: double.infinity,
    height: height,
    padding: const EdgeInsets.all(20),
    decoration: _cardDeco(context),
    clipBehavior: Clip.hardEdge,
    child: hasTitle
        ? Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _InlineChartTitle(title: title, subtitle: subtitle),
              const SizedBox(height: 12),
              Expanded(child: child),
              if (footer != null) ...[const SizedBox(height: 8), footer],
            ],
          )
        : child,
  );
}

// ─────────────────────────────────────────────────────────────────────────────
// Inline chart title (используется внутри _chartContainer)
// ─────────────────────────────────────────────────────────────────────────────

class _InlineChartTitle extends StatelessWidget {
  final String title;
  final String? subtitle;
  const _InlineChartTitle({required this.title, this.subtitle});

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    mainAxisSize: MainAxisSize.min,
    children: [
      Text(
        title,
        style: Theme.of(context).textTheme.titleMedium!.copyWith(
          fontWeight: FontWeight.bold,
          color: Theme.of(context).colorScheme.onSurface,
        ),
      ),
      if (subtitle != null) ...[
        const SizedBox(height: 2),
        Text(
          subtitle!,
          style: Theme.of(context).textTheme.bodySmall!.copyWith(
            color: Theme.of(context).colorScheme.outline,
          ),
        ),
      ],
    ],
  );
}

// ─────────────────────────────────────────────────────────────────────────────
// Section label — единый стиль, fontSize 22
// ─────────────────────────────────────────────────────────────────────────────

class _SectionLabel extends StatelessWidget {
  final String text;
  const _SectionLabel(this.text);

  @override
  Widget build(BuildContext context) => Text(
    text,
    style: Theme.of(context).textTheme.bodyLarge!.copyWith(
      fontSize: 22,
      fontWeight: FontWeight.bold,
      color: Theme.of(context).colorScheme.onSurface,
    ),
  );
}

// ─────────────────────────────────────────────────────────────────────────────
// Overview
// ─────────────────────────────────────────────────────────────────────────────

class _OverviewSection extends StatelessWidget {
  final StatisticsState state;
  const _OverviewSection({required this.state});

  @override
  Widget build(BuildContext context) {
    if (state is StatisticsLoading || state is StatisticsInitial) {
      return _skeleton(context, height: 280);
    }
    if (state is StatisticsError) {
      return _ErrorCard(message: (state as StatisticsError).message);
    }

    final overview = (state as StatisticsLoaded).data.overview;
    final pct = (overview.avgCompletionRate * 100).toStringAsFixed(0);

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: const EdgeInsets.all(18),
          decoration: _cardDeco(context),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    S.of(context).executionFor30Days,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: Theme.of(
                        context,
                      ).colorScheme.primary.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      '$pct%',
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.primary,
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: LinearProgressIndicator(
                  value: overview.avgCompletionRate.clamp(0.0, 1.0),
                  minHeight: 8,
                  backgroundColor: Theme.of(
                    context,
                  ).colorScheme.onSurface.withOpacity(0.08),
                  valueColor: AlwaysStoppedAnimation(
                    Theme.of(context).colorScheme.primary,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        OverviewCardsRow(overview: overview),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Daily
// ─────────────────────────────────────────────────────────────────────────────

class _DailySection extends StatelessWidget {
  final StatisticsState state;
  const _DailySection({required this.state});

  @override
  Widget build(BuildContext context) {
    if (state is StatisticsLoading || state is StatisticsInitial) {
      return _skeleton(context);
    }
    if (state is StatisticsError) return _empty(context);

    final data = (state as StatisticsLoaded).data.dailyCompletion;
    if (data.isEmpty) return _empty(context);

    return _chartContainer(
      context,
      height: 280,
      title: S.of(context).careExecutionTitle,
      subtitle: S.of(context).last30DaysLabel,
      child: DailyCompletionChart(data: data),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Monthly
// ─────────────────────────────────────────────────────────────────────────────

class _MonthlySection extends StatelessWidget {
  final StatisticsState state;
  const _MonthlySection({required this.state});

  @override
  Widget build(BuildContext context) {
    if (state is StatisticsLoading || state is StatisticsInitial) {
      return _skeleton(context);
    }
    if (state is StatisticsError) return _empty(context);

    final data = (state as StatisticsLoaded).data.monthlyActivity;
    if (data.isEmpty) return _empty(context);

    return MonthlyActivityChart(data: data);
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Pie
// ─────────────────────────────────────────────────────────────────────────────

class _PieSection extends StatelessWidget {
  final StatisticsState state;
  const _PieSection({required this.state});

  @override
  Widget build(BuildContext context) {
    if (state is StatisticsLoading || state is StatisticsInitial) {
      return _skeleton(context, height: 200);
    }
    if (state is StatisticsError) return _empty(context);

    final data = (state as StatisticsLoaded).data.categoryDistribution;
    if (data.isEmpty) return _empty(context);

    return CategoryPieChart(data: data);
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Skin progress insight — comment under the Skin Progress chart
// ─────────────────────────────────────────────────────────────────────────────

class _SkinProgressInsight extends StatelessWidget {
  final List<ProgressPoint> trend;
  const _SkinProgressInsight({required this.trend});

  @override
  Widget build(BuildContext context) {
    if (trend.length < 2) return const SizedBox.shrink();

    final last = trend.last.mark;
    final prev = trend[trend.length - 2].mark;
    final diff = last - prev;

    final IconData icon;
    final Color color;
    final String text;

    if (diff > 0) {
      icon = Icons.trending_up_rounded;
      color = Theme.of(context).colorScheme.primary;
      text = S.of(context).skinProgressBetter(diff);
    } else if (diff < 0) {
      icon = Icons.trending_down_rounded;
      color = Theme.of(context).colorScheme.error;
      text = S.of(context).skinProgressWorse(diff.abs());
    } else {
      icon = Icons.trending_flat_rounded;
      color = Theme.of(context).colorScheme.outline;
      text = S.of(context).skinProgressUnchanged;
    }

    return Row(
      children: [
        Icon(icon, size: 20, color: color),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            text,
            style: Theme.of(context).textTheme.bodySmall!.copyWith(
              color: Theme.of(context).colorScheme.outline,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Error card
// ─────────────────────────────────────────────────────────────────────────────

class _ErrorCard extends StatelessWidget {
  final String message;
  const _ErrorCard({required this.message});

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(16),
    decoration: _cardDeco(context),
    child: Row(
      children: [
        Icon(
          Icons.error_outline_rounded,
          color: Theme.of(context).colorScheme.error,
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(message, style: Theme.of(context).textTheme.bodySmall),
        ),
      ],
    ),
  );
}
