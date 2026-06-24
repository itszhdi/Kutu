import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:kutu_frontend/features/account/UI/bloc/account_bloc.dart';
import 'package:kutu_frontend/features/schedule/UI/bloc/daily_routine/daily_routine_bloc.dart';
import 'package:kutu_frontend/features/schedule/domain/entities/daily_step.dart';
import 'package:kutu_frontend/generated/l10n.dart';

class DailyCareWidget extends StatelessWidget {
  const DailyCareWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 370),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const _HeaderSection(),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: BlocBuilder<DailyRoutineBloc, DailyRoutineState>(
                    builder: (context, state) {
                      List<DailyStep> currentSteps = [];

                      if (state is RoutineLoaded) {
                        final hour = DateTime.now().hour;
                        final isMorningTime = hour < 16;

                        currentSteps = state.steps
                            .where(
                              (s) =>
                                  !s.isWeekly && s.isMorning == isMorningTime,
                            )
                            .toList();
                      }

                      return _CardContainer(
                        child: _StepsContent(
                          steps: currentSteps,
                          isLoading: state is RoutineLoading,
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: BlocBuilder<AccountBloc, AccountState>(
                    builder: (context, state) {
                      final score = state.user?.overallScore;
                      return _CardContainer(
                        onTap: () => context.pushNamed('history'),
                        child: _SkinConditionContent(score: score),
                      );
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _HeaderSection extends StatelessWidget {
  const _HeaderSection();

  @override
  Widget build(BuildContext context) {
    final locale = Localizations.localeOf(context).languageCode;
    String formattedDate = DateFormat('d MMMM', locale).format(DateTime.now());

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              S.of(context).yourCareLabel,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w800,
                color: Theme.of(context).colorScheme.onSurface,
                height: 1.0,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              formattedDate,
              style: TextStyle(
                fontSize: 12,
                color: Theme.of(context).colorScheme.outline,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
        Container(
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surface,
            borderRadius: BorderRadius.circular(8),
            boxShadow: [
              BoxShadow(
                color: Theme.of(
                  context,
                ).colorScheme.onSurface.withOpacity(0.05),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: TextButton(
            onPressed: () {
              context.goNamed('care');
            },
            style: TextButton.styleFrom(
              foregroundColor: Theme.of(context).colorScheme.onSurface,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              minimumSize: const Size(110, 40),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  S.of(context).planLabel,
                  style: const TextStyle(fontSize: 16),
                ),
                SizedBox(width: 6),
                Icon(Icons.chevron_right, size: 20),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _CardContainer extends StatelessWidget {
  final Widget child;
  final VoidCallback? onTap;

  const _CardContainer({required this.child, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 170,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Theme.of(context).colorScheme.onSurface.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: child,
      ),
    );
  }
}

class _StepsContent extends StatelessWidget {
  final List<DailyStep> steps;
  final bool isLoading;

  const _StepsContent({required this.steps, this.isLoading = false});

  IconData _getIconForStep(String stepName) {
    final lower = stepName.toLowerCase();
    if (lower.contains('очищ')) return Icons.bubble_chart_outlined;
    if (lower.contains('тоник') || lower.contains('тониз')) {
      return Icons.water_drop_outlined;
    }
    if (lower.contains('увлаж')) return Icons.waves_outlined;
    if (lower.contains('питан')) return Icons.spa_outlined;
    if (lower.contains('солнц') || lower.contains('спф')) {
      return Icons.wb_sunny_outlined;
    }
    if (lower.contains('глаз')) return Icons.remove_red_eye_outlined;
    return Icons.auto_awesome_outlined;
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return Center(
        child: CircularProgressIndicator(
          color: Theme.of(context).colorScheme.onSurface,
        ),
      );
    }

    final totalCount = steps.length;
    final completedCount = steps.where((s) => s.isCompleted).length;
    final displaySteps = steps.take(4).toList();

    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          S.of(context).stepsProgress(completedCount, totalCount),
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
        ),
        const SizedBox(height: 4),
        Expanded(
          child: displaySteps.isEmpty
              ? Center(
                  child: Text(
                    S.of(context).noPlanNow,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 12,
                      color: Theme.of(context).colorScheme.outline,
                    ),
                  ),
                )
              : Center(
                  child: Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    alignment: WrapAlignment.center,
                    children: displaySteps.map((step) {
                      return _IconCircle(
                        icon: _getIconForStep(step.stepName),
                        isCompleted: step.isCompleted,
                      );
                    }).toList(),
                  ),
                ),
        ),
      ],
    );
  }
}

class _IconCircle extends StatelessWidget {
  final IconData icon;
  final bool isCompleted;

  const _IconCircle({required this.icon, required this.isCompleted});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 50,
      height: 50,
      decoration: BoxDecoration(
        color: isCompleted
            ? Theme.of(context).colorScheme.primary
            : Theme.of(context).colorScheme.surface,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: Theme.of(context).colorScheme.onSurface.withOpacity(0.08),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Icon(
        icon,
        size: 28,
        color: isCompleted
            ? Theme.of(context).colorScheme.surface
            : Theme.of(context).colorScheme.primary,
      ),
    );
  }
}

class _SkinConditionContent extends StatelessWidget {
  final int? score;

  const _SkinConditionContent({this.score});

  @override
  Widget build(BuildContext context) {
    final double progressValue = (score ?? 0) / 100.0;
    final String scoreText = score != null ? "$score%" : "--%";

    return Column(
      children: [
        Text(
          S.of(context).skinConditionLabel,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        const Spacer(),
        SizedBox(
          width: 80,
          height: 80,
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Серый фон
              SizedBox(
                width: 80,
                height: 80,
                child: CircularProgressIndicator(
                  value: 1.0,
                  color: Theme.of(context).colorScheme.outline,
                  strokeWidth: 8,
                ),
              ),
              // Цветной прогресс
              SizedBox(
                width: 80,
                height: 80,
                child: CircularProgressIndicator(
                  value: progressValue,
                  color: Theme.of(context).colorScheme.secondary,
                  strokeWidth: 8,
                  strokeCap: StrokeCap.round,
                ),
              ),
              Text(
                scoreText,
                style: TextStyle(
                  fontSize: 20,
                  color: Theme.of(context).colorScheme.secondary,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
        ),
        const Spacer(),
      ],
    );
  }
}
