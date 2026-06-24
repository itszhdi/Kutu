import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:kutu_frontend/features/product/UI/widgets/conflict_dialog.dart';
import 'package:kutu_frontend/features/product/domain/entities/product.dart';
import 'package:kutu_frontend/features/review/UI/widgets/my_reviews_carousel.dart';
import 'package:kutu_frontend/features/schedule/UI/bloc/care/care_bloc.dart';
import 'package:kutu_frontend/features/schedule/UI/bloc/daily_routine/daily_routine_bloc.dart';
import 'package:kutu_frontend/features/schedule/UI/widgets/advices.dart';
import 'package:kutu_frontend/features/schedule/UI/widgets/calendar.dart';
import 'package:kutu_frontend/features/schedule/UI/widgets/likes.dart';
import 'package:kutu_frontend/features/schedule/UI/widgets/steps.dart';
import 'package:kutu_frontend/shared/widgets/app_bar.dart';
import 'package:kutu_frontend/shared/widgets/main_button.dart';
import 'package:kutu_frontend/generated/l10n.dart';
import '../../domain/entities/daily_step.dart';

class DailyRoutineView extends StatelessWidget {
  const DailyRoutineView({super.key});

  List<DateTime> _generateDates() {
    final now = DateTime.now();
    return List.generate(7, (index) => now.add(Duration(days: index - 2)));
  }

  List<Widget> _buildRoutineSection(
    BuildContext context,
    String title,
    IconData icon,
    Color iconColor,
    List<DailyStep> steps,
    DateTime selectedDate,
  ) {
    if (steps.isEmpty) return [];

    final completedCount = steps.where((s) => s.isCompleted).length;

    return [
      SliverPadding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        sliver: SliverToBoxAdapter(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: iconColor.withOpacity(0.1),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(icon, color: iconColor, size: 20),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        title,
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Theme.of(context).colorScheme.onSurface,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Text(
                S.of(context).completedSteps(completedCount, steps.length),
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
              const SizedBox(width: 12),
              GestureDetector(
                onTap: () async {
                  final result = await context.push<Product>(
                    '/add-own-product',
                  );

                  if (result != null && context.mounted) {
                    context.read<CareBloc>().add(
                      AddUserCosmeticToCareEvent(
                        userCosmeticId: result.cosmeticId,
                      ),
                    );
                  }
                },
                child: Container(
                  width: 22,
                  height: 22,
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.onSurface,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Theme.of(context).colorScheme.outline,
                        blurRadius: 2,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Icon(
                    Icons.add,
                    color: Theme.of(context).colorScheme.surface,
                    size: 15,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      const SliverToBoxAdapter(child: SizedBox(height: 20)),
      SliverPadding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        sliver: SliverGrid(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 0.65,
            crossAxisSpacing: 16,
            mainAxisSpacing: 24,
          ),
          delegate: SliverChildBuilderDelegate((context, index) {
            final step = steps[index];
            return StepProductCard(
              step: step,
              onToggle: () {
                context.read<DailyRoutineBloc>().add(ToggleStepStatus(step.id));
              },
              onDelete: () {
                final careId = int.parse(step.id.split('_')[0]);
                context.read<CareBloc>().add(DeleteCareItemEvent(careId));
              },
              onReplace: () async {
                final careId = int.parse(step.id.split('_')[0]);
                final result = await context.push<Product>(
                  '/add-own-product',
                  extra: {
                    'stepNumber': step.stepTypeId,
                    'categoryName': step.stepName,
                  },
                );
                if (result != null && context.mounted) {
                  context.read<CareBloc>().add(
                    AddUserCosmeticToCareEvent(
                      userCosmeticId: result.cosmeticId,
                      replaceCareId: careId,
                    ),
                  );
                }
              },
            );
          }, childCount: steps.length),
        ),
      ),
      const SliverToBoxAdapter(child: SizedBox(height: 30)),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final dates = _generateDates();

    return Scaffold(
      appBar: const CustomAppBar(),
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: SafeArea(
        bottom: false,
        child: BlocListener<CareBloc, CareState>(
          listener: (context, state) {
            if (state is CareLoaded) {
              DateTime selectedDate = DateTime.now();
              final routineState = context.read<DailyRoutineBloc>().state;
              if (routineState is RoutineLoaded) {
                selectedDate = routineState.selectedDate;
              }
              context.read<DailyRoutineBloc>().add(ClearRoutineCache());
              context.read<DailyRoutineBloc>().add(LoadRoutine(selectedDate));
            } else if (state is CareDeleteSuccess) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(S.of(context).careItemRemoved)),
              );
            } else if (state is CareAddSuccess) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(S.of(context).careItemAdded)),
              );
            } else if (state is CareError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.message),
                  backgroundColor: Theme.of(context).colorScheme.error,
                ),
              );
            } else if (state is CareAddError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.message),
                  backgroundColor: Theme.of(context).colorScheme.error,
                ),
              );
            } else if (state is CareHasConflict) {
              showDialog(
                context: context,
                builder: (_) => ConflictDialog(
                  state: state,
                  careBloc: context.read<CareBloc>(),
                  onGoToSearch: () => context.go('/search'),
                ),
              );
            }
          },
          child: BlocBuilder<DailyRoutineBloc, DailyRoutineState>(
            builder: (context, state) {
              DateTime selectedDate = DateTime.now();
              if (state is RoutineLoaded) selectedDate = state.selectedDate;

              return CustomScrollView(
                slivers: [
                  SliverToBoxAdapter(
                    child: SizedBox(
                      height: 150,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 10,
                        ),
                        itemCount: dates.length,
                        itemBuilder: (context, index) {
                          final date = dates[index];
                          final isSelected =
                              date.year == selectedDate.year &&
                              date.month == selectedDate.month &&
                              date.day == selectedDate.day;

                          return CalendarStripItem(
                            date: date,
                            isSelected: isSelected,
                            onTap: () {
                              context.read<DailyRoutineBloc>().add(
                                LoadRoutine(date),
                              );
                            },
                          );
                        },
                      ),
                    ),
                  ),

                  const SliverToBoxAdapter(child: SizedBox(height: 20)),

                  if (state is RoutineLoading)
                    SliverFillRemaining(
                      child: Center(
                        child: CircularProgressIndicator(
                          color: Theme.of(context).colorScheme.onSurface,
                        ),
                      ),
                    )
                  else if (state is RoutineError)
                    SliverFillRemaining(
                      child: Center(child: Text(state.message)),
                    )
                  else if (state is RoutineLoaded) ...[
                    if (state.steps.isEmpty)
                      SliverFillRemaining(
                        hasScrollBody: false,
                        child: Padding(
                          padding: const EdgeInsets.all(24.0),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.face_retouching_natural,
                                size: 80,
                                color: Theme.of(context).colorScheme.outline,
                              ),
                              const SizedBox(height: 16),
                              Text(
                                S.of(context).carePlanEmpty,
                                style: const TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                S.of(context).goToScanSection,
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: Theme.of(
                                    context,
                                  ).colorScheme.onSurface,
                                ),
                              ),
                              const SizedBox(height: 24),
                              MainButton(
                                text: S.of(context).selectCareButton,
                                onPressed: () async {
                                  await context.pushNamed('scan');
                                  if (context.mounted) {
                                    context.read<DailyRoutineBloc>().add(
                                      ClearRoutineCache(),
                                    );
                                    context.read<DailyRoutineBloc>().add(
                                      LoadRoutine(DateTime.now()),
                                    );
                                  }
                                },
                              ),
                            ],
                          ),
                        ),
                      )
                    else ...[
                      ...(() {
                        final morningSteps = state.steps
                            .where((s) => !s.isWeekly && s.isMorning)
                            .toList();
                        final eveningSteps = state.steps
                            .where((s) => !s.isWeekly && !s.isMorning)
                            .toList();
                        final weeklySteps = state.steps
                            .where((s) => s.isWeekly)
                            .toList();

                        return [
                          ..._buildRoutineSection(
                            context,
                            S.of(context).morningCareLabel,
                            Icons.light_mode_rounded,
                            Theme.of(context).colorScheme.tertiary,
                            morningSteps,
                            selectedDate,
                          ),

                          const SliverToBoxAdapter(child: SizedBox(height: 40)),

                          ..._buildRoutineSection(
                            context,
                            S.of(context).eveningCareLabel,
                            Icons.dark_mode_rounded,
                            Theme.of(context).colorScheme.primary,
                            eveningSteps,
                            selectedDate,
                          ),

                          if (weeklySteps.isNotEmpty) ...[
                            const SliverToBoxAdapter(
                              child: SizedBox(height: 40),
                            ),
                            ..._buildRoutineSection(
                              context,
                              S.of(context).additionalCareLabel,
                              Icons.spa_rounded,
                              Theme.of(context).colorScheme.secondary,
                              weeklySteps,
                              selectedDate,
                            ),
                          ],
                        ];
                      })(),

                      const SliverToBoxAdapter(child: SizedBox(height: 20)),
                      const SliverToBoxAdapter(child: _WeatherCareSection()),
                      const SliverToBoxAdapter(child: SizedBox(height: 40)),
                      const SliverToBoxAdapter(
                        child: FavoritesCarouselWidget(),
                      ),
                      const SliverToBoxAdapter(child: SizedBox(height: 40)),
                      const SliverToBoxAdapter(
                        child: MyReviewsCarouselWidget(),
                      ),
                      SliverToBoxAdapter(
                        child: SizedBox(
                          height: 40 + MediaQuery.of(context).padding.bottom,
                        ),
                      ),
                    ],
                  ],
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

class _WeatherCareSection extends StatefulWidget {
  const _WeatherCareSection();

  @override
  State<_WeatherCareSection> createState() => _WeatherCareSectionState();
}

class _WeatherCareSectionState extends State<_WeatherCareSection> {
  @override
  void initState() {
    super.initState();
    context.read<CareBloc>().add(const LoadDailyTipsEvent());
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CareBloc, CareState>(
      buildWhen: (previous, current) =>
          current is DailyTipsLoading ||
          current is DailyTipsLoaded ||
          current is DailyTipsError,
      builder: (context, state) {
        if (state is DailyTipsLoaded) {
          final d = state.tipsData;
          if (d.tips.isEmpty && d.recommendedProducts.isEmpty) {
            return const SizedBox.shrink();
          }
          return WeatherCareWidget(data: d);
        }
        return const SizedBox.shrink();
      },
    );
  }
}
