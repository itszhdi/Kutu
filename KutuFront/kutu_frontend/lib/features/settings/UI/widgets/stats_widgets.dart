import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:kutu_frontend/core/utils/category_localizer.dart';
import 'package:kutu_frontend/features/settings/domain/entities/user_statistics.dart';
import 'package:kutu_frontend/generated/l10n.dart';

Color _chartColor(BuildContext context) => Theme.of(context).colorScheme.error;

Color _secondaryColor(BuildContext context) =>
    Theme.of(context).colorScheme.tertiary;

BoxDecoration _cardDecoration(BuildContext context) => BoxDecoration(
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

Widget _chartTitle(BuildContext context, String title, {String? subtitle}) =>
    Column(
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
            subtitle,
            style: Theme.of(context).textTheme.bodySmall!.copyWith(
              color: Theme.of(context).colorScheme.outline,
            ),
          ),
        ],
      ],
    );

Widget _emptyState(BuildContext context) => Container(
  height: 100,
  alignment: Alignment.center,
  decoration: _cardDecoration(context),
  child: Column(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      Icon(
        Icons.bar_chart_outlined,
        size: 28,
        color: Theme.of(context).colorScheme.outline.withOpacity(0.5),
      ),
      const SizedBox(height: 8),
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

// ─────────────────────────────────────────────────────────────────────────────
// OverviewCardsRow
// ─────────────────────────────────────────────────────────────────────────────

class OverviewCardsRow extends StatelessWidget {
  final OverviewStats overview;
  const OverviewCardsRow({super.key, required this.overview});

  @override
  Widget build(BuildContext context) {
    final pct = (overview.avgCompletionRate * 100).toStringAsFixed(0);
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.zero,
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      childAspectRatio: 1.55,
      children: [
        _OverviewCard(
          label: S.of(context).totalScansLabel,
          value: overview.totalScans.toString(),
          icon: Icons.qr_code_scanner_outlined,
          color: Theme.of(context).colorScheme.primary,
        ),
        _OverviewCard(
          label: S.of(context).thisMonthLabel,
          value: overview.currentMonthScans.toString(),
          icon: Icons.calendar_month_outlined,
          color: Theme.of(context).colorScheme.secondary,
        ),
        _OverviewCard(
          label: S.of(context).careExecutionTitle,
          value: '$pct%',
          icon: Icons.check_circle_outline,
          color: Colors.green,
        ),
        _OverviewCard(
          label: S.of(context).productsInCareLabel,
          value: overview.totalCareItems.toString(),
          icon: Icons.spa_outlined,
          color: Theme.of(context).colorScheme.error,
        ),
        _OverviewCard(
          label: S.of(context).daysSeriesLabel,
          value: '${overview.currentStreak}',
          icon: Icons.local_fire_department_outlined,
          color: Color.fromRGBO(246, 159, 45, 1),
        ),
        _OverviewCard(
          label: S.of(context).bestSeriesLabel,
          value: '${overview.bestStreak} ${S.of(context).daysLabel}',
          icon: Icons.emoji_events_outlined,
          color: Theme.of(context).colorScheme.tertiary,
        ),
      ],
    );
  }
}

class _OverviewCard extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color color;

  const _OverviewCard({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: _cardDecoration(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Icon(icon, color: color, size: 22),
          Text(
            value,
            style: Theme.of(context).textTheme.titleLarge!.copyWith(
              fontWeight: FontWeight.bold,
              color: Theme.of(context).colorScheme.onSurface,
              fontSize: 22,
            ),
          ),
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.bodySmall!.copyWith(
              color: Theme.of(context).colorScheme.outline,
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// DailyCompletionChart
// ─────────────────────────────────────────────────────────────────────────────

class DailyCompletionChart extends StatefulWidget {
  final List<DailyCompletionStat> data;
  const DailyCompletionChart({super.key, required this.data});

  @override
  State<DailyCompletionChart> createState() => _DailyCompletionChartState();
}

class _DailyCompletionChartState extends State<DailyCompletionChart> {
  int? _touchedIndex;

  @override
  Widget build(BuildContext context) {
    if (widget.data.isEmpty) return _emptyState(context);

    final spots = <FlSpot>[
      for (int i = 0; i < widget.data.length; i++)
        FlSpot(i.toDouble(), widget.data[i].completionRate * 100),
    ];

    final locale = Localizations.localeOf(context).languageCode;

    return LineChart(
      LineChartData(
        minY: 0,
        maxY: 105,
        minX: -0.5,
        maxX: widget.data.length - 0.5,
        clipData: const FlClipData.none(),
        gridData: FlGridData(
          show: true,
          drawVerticalLine: false,
          horizontalInterval: 25,
          getDrawingHorizontalLine: (v) => FlLine(
            color: Theme.of(context).colorScheme.outline,
            strokeWidth: 1,
          ),
        ),
        borderData: FlBorderData(show: false),
        titlesData: FlTitlesData(
          leftTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              interval: 25,
              reservedSize: 40,
              getTitlesWidget: (v, _) {
                if (v > 100) return const SizedBox.shrink();
                return Text(
                  '${v.toInt()}%',
                  style: const TextStyle(fontSize: 10),
                );
              },
            ),
          ),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 24,
              interval: 1,
              getTitlesWidget: (value, _) {
                if (value != value.toInt().toDouble()) {
                  return const SizedBox.shrink();
                }

                final idx = value.toInt();

                if (idx == 0 || idx == widget.data.length - 1) {
                  return Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Text(
                      DateFormat('d MMM', locale).format(widget.data[idx].date),
                      style: const TextStyle(fontSize: 9),
                    ),
                  );
                }
                return const SizedBox.shrink();
              },
            ),
          ),
          rightTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
          topTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
        ),
        lineTouchData: LineTouchData(
          touchCallback: (event, response) {
            setState(() {
              _touchedIndex = response?.lineBarSpots?.first.spotIndex;
            });
          },
          touchTooltipData: LineTouchTooltipData(
            getTooltipItems: (spots) => spots
                .map(
                  (s) => LineTooltipItem(
                    '${s.y.toStringAsFixed(0)}%',
                    TextStyle(
                      color: Theme.of(context).colorScheme.surface,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                )
                .toList(),
          ),
        ),
        lineBarsData: [
          LineChartBarData(
            spots: spots,
            isCurved: true,
            preventCurveOverShooting: true,
            color: _chartColor(context),
            barWidth: 2.5,
            dotData: FlDotData(
              show: true,
              getDotPainter: (spot, percent, bar, index) => FlDotCirclePainter(
                radius: index == _touchedIndex ? 5 : 2,
                color: _chartColor(context),
                strokeWidth: 1.5,
                strokeColor: Theme.of(context).colorScheme.surface,
              ),
            ),
            belowBarData: BarAreaData(
              show: true,
              gradient: LinearGradient(
                colors: [
                  _chartColor(context).withOpacity(0.25),
                  _chartColor(context).withOpacity(0.0),
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// MonthlyActivityChart
// ─────────────────────────────────────────────────────────────────────────────

class MonthlyActivityChart extends StatefulWidget {
  final List<MonthlyActivityStat> data;
  const MonthlyActivityChart({super.key, required this.data});

  @override
  State<MonthlyActivityChart> createState() => _MonthlyActivityChartState();
}

class _MonthlyActivityChartState extends State<MonthlyActivityChart> {
  int _touchedGroupIndex = -1;

  @override
  Widget build(BuildContext context) {
    if (widget.data.isEmpty) return _emptyState(context);

    return Container(
      height: 320,
      width: double.infinity,
      clipBehavior: Clip.hardEdge,
      padding: const EdgeInsets.all(20),
      decoration: _cardDecoration(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _chartTitle(
            context,
            S.of(context).activityByMonthTitle,
            subtitle: S.of(context).scansAndCareTitle,
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              _Dot(_chartColor(context)),
              const SizedBox(width: 4),
              Text(
                S.of(context).scansLabel,
                style: Theme.of(context).textTheme.bodySmall,
              ),
              const SizedBox(width: 12),
              _Dot(_secondaryColor(context)),
              const SizedBox(width: 4),
              Text(
                S.of(context).carePercentLabel,
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ),
          const SizedBox(height: 16),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: BarChart(
                BarChartData(
                  maxY: 100,
                  minY: 0,
                  alignment: BarChartAlignment.spaceAround,
                  groupsSpace: 20,
                  barTouchData: BarTouchData(
                    touchCallback: (event, response) {
                      setState(() {
                        _touchedGroupIndex =
                            response?.spot?.touchedBarGroupIndex ?? -1;
                      });
                    },
                    touchTooltipData: BarTouchTooltipData(
                      getTooltipItem: (group, groupIndex, rod, rodIndex) {
                        final item = widget.data[groupIndex];
                        return BarTooltipItem(
                          rodIndex == 0
                              ? S.of(context).scanCountLabel(item.scanCount)
                              : '${(item.avgCompletionRate * 100).toStringAsFixed(0)}%',
                          TextStyle(
                            color: Theme.of(context).colorScheme.surface,
                            fontSize: 11,
                          ),
                        );
                      },
                    ),
                  ),
                  titlesData: FlTitlesData(
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 28,
                        getTitlesWidget: (value, _) {
                          final idx = value.toInt();
                          if (idx < 0 || idx >= widget.data.length) {
                            return const SizedBox.shrink();
                          }
                          return Padding(
                            padding: const EdgeInsets.only(top: 6),
                            child: Text(
                              DateFormat.MMM(
                                Localizations.localeOf(context).languageCode,
                              ).format(
                                DateTime.parse('${widget.data[idx].month}-01'),
                              ),
                              style: const TextStyle(fontSize: 10),
                            ),
                          );
                        },
                      ),
                    ),
                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 36,
                        interval: 25,
                        getTitlesWidget: (v, _) => Text(
                          v.toInt().toString(),
                          style: const TextStyle(fontSize: 10),
                        ),
                      ),
                    ),
                    rightTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                    topTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                  ),
                  gridData: FlGridData(
                    show: true,
                    drawVerticalLine: false,
                    horizontalInterval: 25,
                    getDrawingHorizontalLine: (v) => FlLine(
                      color: Theme.of(
                        context,
                      ).colorScheme.onSurface.withOpacity(0.07),
                      strokeWidth: 1,
                    ),
                  ),
                  borderData: FlBorderData(show: false),
                  barGroups: List.generate(widget.data.length, (i) {
                    final item = widget.data[i];
                    final isTouched = i == _touchedGroupIndex;
                    return BarChartGroupData(
                      x: i,
                      barRods: [
                        BarChartRodData(
                          toY: item.scanCount.toDouble().clamp(0.0, 100.0),
                          color: isTouched
                              ? _chartColor(context)
                              : _chartColor(context).withOpacity(0.7),
                          width: 10,
                          borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(4),
                          ),
                        ),
                        BarChartRodData(
                          toY: (item.avgCompletionRate * 100).clamp(0.0, 100.0),
                          color: isTouched
                              ? _secondaryColor(context)
                              : _secondaryColor(context).withOpacity(0.7),
                          width: 10,
                          borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(4),
                          ),
                        ),
                      ],
                    );
                  }),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// CategoryPieChart
// ─────────────────────────────────────────────────────────────────────────────

class CategoryPieChart extends StatefulWidget {
  final List<CategoryUsageStat> data;
  const CategoryPieChart({super.key, required this.data});

  @override
  State<CategoryPieChart> createState() => _CategoryPieChartState();
}

class _CategoryPieChartState extends State<CategoryPieChart> {
  int _touchedIndex = -1;

  @override
  Widget build(BuildContext context) {
    if (widget.data.isEmpty) return _emptyState(context);

    final colors = Theme.of(context).colorScheme;
    final palette = [
      Color.fromRGBO(119, 156, 227, 1),
      Color.fromRGBO(180, 100, 241, 0.612),
      Color(0xFFFFB74D),
      Color.fromRGBO(241, 143, 142, 1),
      Color.fromRGBO(51, 87, 155, 1),
      Color.fromRGBO(246, 159, 45, 1),
    ];

    return Container(
      width: double.infinity,
      clipBehavior: Clip.hardEdge,
      padding: const EdgeInsets.all(20),
      decoration: _cardDecoration(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          _chartTitle(
            context,
            S.of(context).careCategories,
            subtitle: S.of(context).careByTypes,
          ),
          const SizedBox(height: 24),

          SizedBox(
            height: 180,
            child: PieChart(
              PieChartData(
                pieTouchData: PieTouchData(
                  touchCallback: (event, response) {
                    setState(() {
                      _touchedIndex =
                          response?.touchedSection?.touchedSectionIndex ?? -1;
                    });
                  },
                ),
                sectionsSpace: 2,
                centerSpaceRadius: 40,
                sections: List.generate(widget.data.length, (i) {
                  final item = widget.data[i];
                  final isTouched = i == _touchedIndex;
                  return PieChartSectionData(
                    color: palette[i % palette.length],
                    value: item.percentage,
                    radius: isTouched ? 50 : 42,
                    title: isTouched
                        ? '${item.percentage.toStringAsFixed(0)}%'
                        : '',
                    titleStyle: TextStyle(
                      color: Theme.of(context).colorScheme.surface,
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                    ),
                  );
                }),
              ),
            ),
          ),

          const SizedBox(height: 24),

          // 3. Легенда под графиком
          Column(
            mainAxisSize: MainAxisSize.min,
            children: List.generate(widget.data.length, (i) {
              final item = widget.data[i];
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: _Dot(palette[i % palette.length]),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        localizeCategory(context, item.categoryName),
                        style: Theme.of(
                          context,
                        ).textTheme.bodySmall?.copyWith(height: 1.3),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      '${item.percentage.toStringAsFixed(0)}%',
                      style: Theme.of(context).textTheme.bodySmall!.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              );
            }),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// ProgressLineChart
// ─────────────────────────────────────────────────────────────────────────────

class ProgressLineChart extends StatelessWidget {
  final List<ProgressPoint> data;
  const ProgressLineChart({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    if (data.isEmpty) return _emptyState(context);

    final locale = Localizations.localeOf(context).languageCode;
    final firstDate = DateTime.parse(data.first.date);
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    int totalDays = today.difference(firstDate).inDays;
    if (totalDays <= 0) totalDays = 1;

    final spots = data.map((e) {
      final dt = DateTime.parse(e.date);
      final daysSinceFirst = dt.difference(firstDate).inDays;
      return FlSpot(
        daysSinceFirst.toDouble(),
        e.mark.toDouble().clamp(0.0, 100.0),
      );
    }).toList();

    return LineChart(
      LineChartData(
        minY: 0,
        maxY: 100,
        minX: 0,
        maxX: totalDays.toDouble(),
        clipData: const FlClipData.none(),
        gridData: FlGridData(
          show: true,
          drawVerticalLine: false,
          horizontalInterval: 25,
          getDrawingHorizontalLine: (v) => FlLine(
            color: Theme.of(context).colorScheme.outline.withOpacity(0.3),
            strokeWidth: 1,
          ),
        ),
        borderData: FlBorderData(show: false),
        titlesData: FlTitlesData(
          leftTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 40,
              interval: 25,
              getTitlesWidget: (v, _) => Container(
                alignment: Alignment.centerRight,
                padding: const EdgeInsets.only(right: 20),
                child: Text(
                  v.toInt().toString(),
                  style: TextStyle(
                    fontSize: 10,
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                ),
              ),
            ),
          ),

          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 32,
              interval: totalDays.toDouble(),
              getTitlesWidget: (value, _) {
                final textStyle = TextStyle(
                  fontSize: 10,
                  color: Theme.of(context).colorScheme.onSurface,
                );

                if (value == 0) {
                  return Transform.translate(
                    offset: const Offset(25, 0),
                    child: Padding(
                      padding: const EdgeInsets.only(top: 10),
                      child: Text(
                        DateFormat('d MMM yyyy', locale).format(firstDate),
                        style: textStyle,
                      ),
                    ),
                  );
                }
                if (value == totalDays.toDouble()) {
                  return Transform.translate(
                    offset: const Offset(-25, 0),
                    child: Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: Text(
                        DateFormat('d MMM yyyy', locale).format(today),
                        style: textStyle,
                      ),
                    ),
                  );
                }
                return const SizedBox.shrink();
              },
            ),
          ),
          rightTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
          topTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
        ),
        lineTouchData: LineTouchData(
          touchTooltipData: LineTouchTooltipData(
            getTooltipItems: (spots) => spots.map((s) {
              final item = data[s.spotIndex];
              return LineTooltipItem(
                '${item.date}\n${s.y.toInt()} ${S.of(context).scorePointLabel}',
                TextStyle(
                  color: Theme.of(context).colorScheme.surface,
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                ),
              );
            }).toList(),
          ),
        ),
        lineBarsData: [
          LineChartBarData(
            spots: spots,
            isCurved: true,
            preventCurveOverShooting: true,
            color: _secondaryColor(context),
            barWidth: 2.5,
            dotData: FlDotData(
              show: true,
              getDotPainter: (spot, _, bar, __) => FlDotCirclePainter(
                radius: 3.5,
                color: _secondaryColor(context),
                strokeWidth: 1.5,
                strokeColor: Theme.of(context).colorScheme.surface,
              ),
            ),
            belowBarData: BarAreaData(
              show: true,
              gradient: LinearGradient(
                colors: [
                  _secondaryColor(context).withOpacity(0.2),
                  _secondaryColor(context).withOpacity(0.0),
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Shared dot indicator for legends
// ─────────────────────────────────────────────────────────────────────────────

class _Dot extends StatelessWidget {
  final Color color;
  const _Dot(this.color);

  @override
  Widget build(BuildContext context) => Container(
    width: 10,
    height: 10,
    decoration: BoxDecoration(color: color, shape: BoxShape.circle),
  );
}
