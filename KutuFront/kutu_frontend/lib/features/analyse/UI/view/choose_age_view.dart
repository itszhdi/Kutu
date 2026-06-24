import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:kutu_frontend/features/analyse/UI/bloc/analyse_bloc.dart';
import 'package:kutu_frontend/generated/l10n.dart';
import 'package:kutu_frontend/shared/widgets/frosted_glass_card.dart';
import 'package:kutu_frontend/shared/widgets/main_button.dart';
import 'package:kutu_frontend/shared/widgets/navigation_button.dart';

class AgeSelectionView extends StatefulWidget {
  const AgeSelectionView({super.key});

  @override
  State<AgeSelectionView> createState() => _AgeSelectionViewState();
}

class _AgeSelectionViewState extends State<AgeSelectionView> {
  final int minYear = 1940;
  late int maxYear;

  late int selectedDay;
  late int selectedMonth;
  late int selectedYear;

  late FixedExtentScrollController _dayController;
  late FixedExtentScrollController _monthController;
  late FixedExtentScrollController _yearController;

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    maxYear = now.year;

    selectedDay = now.day;
    selectedMonth = now.month;
    selectedYear = 2000;

    _dayController = FixedExtentScrollController(initialItem: selectedDay - 1);
    _monthController = FixedExtentScrollController(
      initialItem: selectedMonth - 1,
    );
    _yearController = FixedExtentScrollController(
      initialItem: selectedYear - minYear,
    );
  }

  @override
  void dispose() {
    _dayController.dispose();
    _monthController.dispose();
    _yearController.dispose();
    super.dispose();
  }

  int _getDaysInMonth(int year, int month) {
    return DateTime(year, month + 1, 0).day;
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        SingleChildScrollView(
          padding: const EdgeInsets.only(top: 150, bottom: 40),
          child: FrostedGlassCard(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                vertical: 60.0,
                horizontal: 20.0,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    S.of(context).chooseDateTitle,
                    style: Theme.of(context).textTheme.displayMedium,
                  ),
                  const SizedBox(height: 50),

                  SizedBox(
                    height: 250,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        Container(
                          height: 50,
                          decoration: BoxDecoration(
                            border: Border.symmetric(
                              horizontal: BorderSide(
                                color: Theme.of(context).colorScheme.surface,
                                width: 0.5,
                              ),
                            ),
                          ),
                        ),

                        Row(
                          children: [
                            Expanded(
                              flex: 2,
                              child: _buildListWheel(
                                controller: _dayController,
                                itemCount: 31,
                                onSelectedItemChanged: (index) {
                                  setState(() {
                                    selectedDay = index + 1;
                                  });
                                },
                                itemBuilder: (context, index) {
                                  final val = index + 1;
                                  return _buildItem(
                                    context,
                                    val.toString().padLeft(2, '0'),
                                    selectedDay == val,
                                  );
                                },
                              ),
                            ),

                            Expanded(
                              flex: 2,
                              child: _buildListWheel(
                                controller: _monthController,
                                itemCount: 12,
                                onSelectedItemChanged: (index) {
                                  setState(() {
                                    selectedMonth = index + 1;
                                  });
                                },
                                itemBuilder: (context, index) {
                                  final val = index + 1;
                                  return _buildItem(
                                    context,
                                    val.toString().padLeft(2, '0'),
                                    selectedMonth == val,
                                  );
                                },
                              ),
                            ),

                            Expanded(
                              flex: 3,
                              child: _buildListWheel(
                                controller: _yearController,
                                itemCount: maxYear - minYear + 1,
                                onSelectedItemChanged: (index) {
                                  setState(() {
                                    selectedYear = minYear + index;
                                  });
                                },
                                itemBuilder: (context, index) {
                                  final val = minYear + index;
                                  return _buildItem(
                                    context,
                                    val.toString(),
                                    selectedYear == val,
                                  );
                                },
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 60),

                  BlocBuilder<AnalyseBloc, AnalyseState>(
                    builder: (context, state) {
                      return SizedBox(
                        width: double.infinity,
                        child: MainButton(
                          text: S.of(context).nextButton,
                          isLoading: state is AnalyseLoading,
                          onPressed: () {
                            int finalDay = selectedDay;
                            final maxDays = _getDaysInMonth(
                              selectedYear,
                              selectedMonth,
                            );
                            if (finalDay > maxDays) {
                              finalDay = maxDays;
                            }

                            final birthDate = DateTime(
                              selectedYear,
                              selectedMonth,
                              finalDay,
                            );

                            context.read<AnalyseBloc>().add(
                              SaveBirthDateEvent(birthDate),
                            );
                          },
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ),

        // Кнопка назад
        Positioned(
          top: 0,
          left: 0,
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.only(left: 20.0, top: 10.0),
              child: NavigationButton(onPressed: () => context.pop()),
            ),
          ),
        ),
      ],
    );
  }
}

Widget _buildListWheel({
  required FixedExtentScrollController controller,
  required int itemCount,
  required ValueChanged<int> onSelectedItemChanged,
  required Widget Function(BuildContext, int) itemBuilder,
}) {
  return ListWheelScrollView.useDelegate(
    controller: controller,
    itemExtent: 40,
    perspective: 0.005,
    diameterRatio: 1.2,
    physics: const FixedExtentScrollPhysics(),
    onSelectedItemChanged: onSelectedItemChanged,
    childDelegate: ListWheelChildBuilderDelegate(
      childCount: itemCount,
      builder: itemBuilder,
    ),
  );
}

Widget _buildItem(BuildContext context, String text, bool isSelected) {
  return Center(
    child: Text(
      text,
      style: TextStyle(
        fontSize: isSelected ? 24 : 18,
        fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
        color: isSelected
            ? Theme.of(context).colorScheme.onSurface
            : Theme.of(context).colorScheme.surface,
      ),
    ),
  );
}
