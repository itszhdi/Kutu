import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kutu_frontend/core/DI/injection_container.dart';
import 'package:kutu_frontend/features/analyse/UI/bloc/analyse_bloc.dart';
import 'package:kutu_frontend/generated/l10n.dart';
import 'package:kutu_frontend/shared/themes/app_pallete.dart';
import 'package:kutu_frontend/shared/widgets/main_button.dart';

class SkinRatingPopup extends StatefulWidget {
  const SkinRatingPopup({super.key});

  @override
  State<SkinRatingPopup> createState() => _SkinRatingPopupState();
}

class _SkinRatingPopupState extends State<SkinRatingPopup> {
  int _currentRating = 0;

  final Color _colorLow = AppPalette.dangerColor;
  final Color _colorMedium = AppPalette.accentColor;
  final Color _colorHigh = AppPalette.thirdAccentColor;

  Color _getStarColor() {
    if (_currentRating <= 4) {
      return _colorLow;
    } else if (_currentRating <= 7) {
      return _colorMedium;
    } else {
      return _colorHigh;
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<AnalyseBloc>(),
      child: BlocListener<AnalyseBloc, AnalyseState>(
        listener: (context, state) {
          if (state is AnalyseSuccess) {
            Navigator.of(context).pop();
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(S.of(context).skinRatingSaved)),
            );
          } else if (state is AnalyseFailure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: Theme.of(context).colorScheme.onSurface,
              ),
            );
          }
        },
        child: Dialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          backgroundColor: Theme.of(context).colorScheme.surface,
          insetPadding: const EdgeInsets.symmetric(horizontal: 16),
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Align(
                  alignment: Alignment.centerRight,
                  child: GestureDetector(
                    onTap: () => Navigator.of(context).pop(),
                    child: Icon(
                      Icons.close,
                      color: Theme.of(context).colorScheme.onSurface,
                      size: 20,
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                Text(
                  S.of(context).skinRatingQuestion,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 25),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: List.generate(10, (index) {
                    int starValue = index + 1;
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          _currentRating = starValue;
                        });
                      },
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 1.0),
                        child: Icon(
                          starValue <= _currentRating
                              ? Icons.star_rounded
                              : Icons.star_outline_rounded,
                          color: starValue <= _currentRating
                              ? _getStarColor()
                              : Theme.of(context).colorScheme.onSurface,
                          size: 30,
                        ),
                      ),
                    );
                  }),
                ),

                const SizedBox(height: 8),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 8.0),
                      child: Text(
                        "1",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                          color: Theme.of(context).colorScheme.onSurface,
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(right: 8.0),
                      child: Text(
                        "10",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                          color: Theme.of(context).colorScheme.onSurface,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 30),

                // Добавлена кнопка сохранения
                BlocBuilder<AnalyseBloc, AnalyseState>(
                  builder: (context, state) {
                    return MainButton(
                      text: S.of(context).saveButton,
                      isLoading: state is AnalyseLoading,
                      onPressed: _currentRating > 0
                          ? () {
                              context.read<AnalyseBloc>().add(
                                SubmitSkinRatingEvent(_currentRating),
                              );
                            }
                          : null, // Кнопка неактивна, пока не выбрана оценка
                    );
                  },
                ),
                const SizedBox(height: 10),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
