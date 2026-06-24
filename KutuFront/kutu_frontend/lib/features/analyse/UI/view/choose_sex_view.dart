import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:kutu_frontend/features/analyse/UI/bloc/analyse_bloc.dart';
import 'package:kutu_frontend/features/analyse/domain/entities/genger_options.dart';
import 'package:kutu_frontend/generated/l10n.dart';
import 'package:kutu_frontend/shared/widgets/frosted_glass_card.dart';
import 'package:kutu_frontend/shared/widgets/main_button.dart';
import 'package:kutu_frontend/shared/widgets/navigation_button.dart';

class ChooseSexView extends StatefulWidget {
  const ChooseSexView({super.key});

  @override
  State<ChooseSexView> createState() => _ChooseSexViewState();
}

class _ChooseSexViewState extends State<ChooseSexView> {
  String? _selectedGenderCode;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final genders = [
      GenderOption(code: 'female', name: s.genderFemale, icon: Icons.female),
      GenderOption(code: 'male', name: s.genderMale, icon: Icons.male),
      GenderOption(
        code: 'other',
        name: s.genderNotSpecify,
        icon: Icons.transgender,
      ),
    ];

    return Stack(
      children: [
        Center(
          child: SingleChildScrollView(
            child: FrostedGlassCard(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: 65.0,
                  horizontal: 30.0,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      s.chooseSexTitle,
                      style: Theme.of(context).textTheme.displayMedium,
                    ),
                    const SizedBox(height: 60),

                    ...genders.map(
                      (gender) => _buildGenderTile(
                        context,
                        name: gender.name,
                        icon: gender.icon,
                        isSelected: _selectedGenderCode == gender.code,
                        onTap: () =>
                            setState(() => _selectedGenderCode = gender.code),
                      ),
                    ),

                    const SizedBox(height: 90),

                    BlocBuilder<AnalyseBloc, AnalyseState>(
                      builder: (context, state) {
                        return SizedBox(
                          width: double.infinity,
                          child: MainButton(
                            text: s.continueButton,
                            isLoading: state is AnalyseLoading,
                            onPressed: _selectedGenderCode == null
                                ? null
                                : () => context.read<AnalyseBloc>().add(
                                    SaveSexEvent(_selectedGenderCode!),
                                  ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),

        Positioned(
          top: 15,
          left: 20,
          child: SafeArea(
            child: NavigationButton(onPressed: () => context.pop()),
          ),
        ),
      ],
    );
  }

  Widget _buildGenderTile(
    BuildContext context, {
    required String name,
    required IconData icon,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 25.0),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: Theme.of(context).colorScheme.onSurface,
              width: 0.5,
            ),
          ),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              color: Theme.of(context).colorScheme.onSurface,
              size: 24,
            ),
            const SizedBox(width: 15),
            Expanded(
              child: Text(
                name,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontWeight: isSelected ? FontWeight.w500 : FontWeight.normal,
                ),
              ),
            ),
            if (isSelected)
              Icon(
                Icons.check,
                color: Theme.of(context).colorScheme.onSurface,
                size: 25,
              ),
          ],
        ),
      ),
    );
  }
}
