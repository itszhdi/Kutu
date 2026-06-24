import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:kutu_frontend/core/utils/app_constans.dart';
import 'package:kutu_frontend/features/analyse/UI/bloc/analyse_bloc.dart';
import 'package:kutu_frontend/features/analyse/UI/widgets/nav_button_white.dart';
import 'package:kutu_frontend/features/search/data/models/type_model.dart';
import 'package:kutu_frontend/generated/l10n.dart';
import 'package:kutu_frontend/shared/widgets/frosted_glass_card.dart';
import 'package:kutu_frontend/shared/widgets/main_button.dart';

class SkinTypeSelectionView extends StatefulWidget {
  const SkinTypeSelectionView({super.key});

  @override
  State<SkinTypeSelectionView> createState() => _SkinTypeSelectionViewState();
}

class _SkinTypeSelectionViewState extends State<SkinTypeSelectionView> {
  final Set<String> _selectedSkinTypes = {};

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Center(
            child: Padding(
              padding: const EdgeInsets.only(top: 60, bottom: 20),
              child: FrostedGlassCard(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: 40.0,
                    horizontal: 20.0,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            S.of(context).yourSkinTypeTitle,
                            style: Theme.of(context).textTheme.displayMedium,
                          ),
                          IconButton(
                            onPressed: () {
                              context.pushNamed('your-skin-type');
                            },
                            icon: Icon(
                              Icons.help_outline,
                              color: Theme.of(context).colorScheme.onSurface,
                              size: 24,
                            ),
                            padding: EdgeInsets.zero,
                            constraints: const BoxConstraints(),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),

                      ConstrainedBox(
                        constraints: BoxConstraints(
                          maxHeight: MediaQuery.of(context).size.height * 0.6,
                        ),
                        child: BlocBuilder<AnalyseBloc, AnalyseState>(
                          buildWhen: (previous, current) =>
                              current is SkinTypesLoaded ||
                              current is AnalyseLoading,
                          builder: (context, state) {
                            if (state is AnalyseLoading) {
                              return Center(
                                child: CircularProgressIndicator(
                                  color: Theme.of(
                                    context,
                                  ).colorScheme.onSurface,
                                ),
                              );
                            }

                            List<SkinTypeModel> types = [];
                            if (state is SkinTypesLoaded) {
                              types = state.skinTypes;
                            }

                            return GridView.builder(
                              shrinkWrap: true,
                              itemCount: types.length,
                              gridDelegate:
                                  const SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 2,
                                    crossAxisSpacing: 15,
                                    mainAxisSpacing: 15,
                                    childAspectRatio: 0.85,
                                  ),
                              itemBuilder: (context, index) {
                                return _buildSkinCard(types[index]);
                              },
                            );
                          },
                        ),
                      ),

                      const SizedBox(height: 20),

                      BlocBuilder<AnalyseBloc, AnalyseState>(
                        builder: (context, state) {
                          final isButtonEnabled = _selectedSkinTypes.isNotEmpty;

                          return MainButton(
                            text: S.of(context).continueButton,
                            isLoading: state is AnalyseLoading,
                            onPressed: !isButtonEnabled
                                ? null
                                : () {
                                    context.read<AnalyseBloc>().add(
                                      SaveSkinTypeEvent(
                                        _selectedSkinTypes.toList(),
                                      ),
                                    );
                                  },
                          );
                        },
                      ),
                      const SizedBox(height: 10),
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

          Positioned(
            top: 15,
            right: 20,
            child: SafeArea(
              child: TextButton(
                onPressed: () {
                  context.read<AnalyseBloc>().add(SaveSkinTypeEvent(null));
                },
                child: Text(
                  S.of(context).cannotDetermineButton,
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.onSurface,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSkinCard(SkinTypeModel skin) {
    final isSelected = _selectedSkinTypes.contains(skin.name);

    return GestureDetector(
      onTap: () => setState(() {
        if (isSelected) {
          _selectedSkinTypes.remove(skin.name);
        } else {
          _selectedSkinTypes.add(skin.name);
        }
      }),
      child: Container(
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected
                ? Theme.of(context).colorScheme.onSurface
                : Colors.transparent,
            width: 2,
          ),
        ),
        child: Column(
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(10),
                ),
                child: Image.network(
                  buildStaticUrl(skin.photo),
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    color: Theme.of(context).colorScheme.outline,
                    child: Icon(
                      Icons.image_not_supported,
                      color: Theme.of(context).colorScheme.outline,
                    ),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      skin.name,
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.onSurface,
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                    ),
                  ),
                  _buildCheckbox(isSelected),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCheckbox(bool isSelected) {
    return Container(
      width: 20,
      height: 20,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: isSelected
              ? Theme.of(context).colorScheme.onSurface
              : Theme.of(context).colorScheme.outline,
          width: 1.5,
        ),
        color: isSelected
            ? Theme.of(context).colorScheme.onSurface
            : Colors.transparent,
      ),
      child: isSelected
          ? Icon(
              Icons.check,
              size: 14,
              color: Theme.of(context).colorScheme.surface,
            )
          : null,
    );
  }
}
