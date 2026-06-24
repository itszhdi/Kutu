import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:kutu_frontend/core/utils/category_localizer.dart';
import 'package:kutu_frontend/features/auth/UI/bloc/auth_bloc.dart';
import 'package:kutu_frontend/features/product/UI/widgets/selectable_product_card.dart';
import 'package:kutu_frontend/features/product/domain/entities/product.dart';
import 'package:kutu_frontend/features/recommendations/UI/bloc/recommendation_bloc.dart';
import 'package:kutu_frontend/features/recommendations/domain/entities/recommendation_step.dart';
import 'package:kutu_frontend/features/schedule/UI/bloc/daily_routine/daily_routine_bloc.dart';
import 'package:kutu_frontend/shared/widgets/app_bar.dart';
import 'package:kutu_frontend/shared/widgets/main_button.dart';
import 'package:kutu_frontend/generated/l10n.dart';

bool _isUnlimitedType(String type) {
  final lower = type.toLowerCase();
  return lower.contains('крем') ||
      lower.contains('сыворотк') ||
      lower.contains('эссенц') ||
      lower.contains('cream') ||
      lower.contains('serum') ||
      lower.contains('essence') ||
      lower.contains('krem');
}

class RecommendationsView extends StatefulWidget {
  const RecommendationsView({super.key});

  @override
  State<RecommendationsView> createState() => _RecommendationsViewState();
}

const _sortPopular = 'popular';
const _sortNew = 'new';
const _sortRating = 'rating';
const _sortPriceDesc = 'price_desc';
const _sortPriceAsc = 'price_asc';
const _sortPriceDefault = 'price_default';
const _countryAll = '__all__';

class _RecommendationsViewState extends State<RecommendationsView> {
  String _selectedRateSort = _sortPopular;
  String? _selectedPriceSort;
  String? _selectedCountry;

  final Map<int, Set<String>> _selectedProducts = {};
  final Map<String, Product> _productById = {};
  final Map<int, List<Product>> _userAddedProducts = {};

  static const List<String> _categoryOrder = [
    'Очищение',
    'Тонизирование',
    'Увлажнение',
    'Уход за кожей вокруг глаз',
    'Питание',
    'Защита от солнца (SPF)',
    'Дополнительный уход',
  ];

  static const Set<String> _multipleSelectionCategories = {
    'Очищение',
    'Увлажнение',
    'Питание',
    'Дополнительный уход',
  };

  static const Set<String> _mandatoryCategoryNames = {
    'Очищение',
    'Тонизирование',
    'Увлажнение',
    'Защита от солнца (SPF)',
  };

  @override
  Widget build(BuildContext context) {
    return BlocListener<RecommendationBloc, RecommendationState>(
      listener: (context, state) {
        if (state is RecommendationSaveSuccess) {
          context.read<AuthBloc>().add(MarkOnboardingCompleteEvent());
          context.read<DailyRoutineBloc>().add(ClearRoutineCache());
          context.read<DailyRoutineBloc>().add(LoadRoutine(DateTime.now()));
          context.go('/my-care');
        } else if (state is RecommendationError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.message),
              backgroundColor: Theme.of(context).colorScheme.error,
            ),
          );
        }
      },
      child: Scaffold(
        backgroundColor: Theme.of(context).colorScheme.surface,
        appBar: LayerAppBar(title: S.of(context).recommendationsTitle),
        body: Column(
          children: [
            Expanded(
              child: BlocBuilder<RecommendationBloc, RecommendationState>(
                builder: (context, state) {
                  if (state is RecommendationLoading ||
                      state is RecommendationSaving) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (state is RecommendationLoaded) {
                    final sortedSteps =
                        List<RecommendationStep>.from(state.steps)
                          ..sort((a, b) {
                            int indexA = _categoryOrder.indexOf(a.categoryName);
                            int indexB = _categoryOrder.indexOf(b.categoryName);
                            if (indexA == -1) indexA = 99;
                            if (indexB == -1) indexB = 99;
                            return indexA.compareTo(indexB);
                          });

                    final mandatorySteps = sortedSteps
                        .where(
                          (s) =>
                              _mandatoryCategoryNames.contains(s.categoryName),
                        )
                        .toList();
                    final optionalSteps = sortedSteps
                        .where(
                          (s) =>
                              !_mandatoryCategoryNames.contains(s.categoryName),
                        )
                        .toList();

                    return Column(
                      children: [
                        _buildFiltersRow(state.countries),
                        Expanded(
                          child: ListView(
                            padding: EdgeInsets.zero,
                            children: [
                              ...mandatorySteps.asMap().entries.map((entry) {
                                return _buildStepSection(
                                  entry.value,
                                  entry.key + 1,
                                );
                              }),
                              if (optionalSteps.isNotEmpty)
                                ...optionalSteps.asMap().entries.map((entry) {
                                  return _buildStepSection(
                                    entry.value,
                                    mandatorySteps.length + entry.key + 1,
                                  );
                                }),
                            ],
                          ),
                        ),
                      ],
                    );
                  }
                  return const SizedBox.shrink();
                },
              ),
            ),
            _buildBottomButton(),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomButton() {
    return BlocBuilder<RecommendationBloc, RecommendationState>(
      builder: (context, state) {
        bool isValid = false;

        if (state is RecommendationLoaded) {
          final requiredSteps = state.steps
              .where((s) => _mandatoryCategoryNames.contains(s.categoryName))
              .toList();

          if (requiredSteps.isEmpty) {
            isValid = _selectedProducts.values.any((set) => set.isNotEmpty);
          } else {
            isValid = requiredSteps.every(
              (step) =>
                  _selectedProducts.containsKey(step.stepNumber) &&
                  _selectedProducts[step.stepNumber]!.isNotEmpty,
            );
          }
        }

        final isSaving = state is RecommendationSaving;

        return Container(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 25),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surface,
            boxShadow: [
              BoxShadow(
                color: Theme.of(
                  context,
                ).colorScheme.onSurface.withOpacity(0.05),
                blurRadius: 10,
                offset: const Offset(0, -5),
              ),
            ],
          ),
          child: SafeArea(
            top: false,
            child: MainButton(
              text: isSaving
                  ? S.of(context).savingLabel
                  : S.of(context).getPlanButton,
              onPressed: (isValid && !isSaving)
                  ? () {
                      context.read<RecommendationBloc>().add(
                        SaveCarePlanEvent(
                          _selectedProducts,
                          Map.from(_productById),
                        ),
                      );
                    }
                  : null,
            ),
          ),
        );
      },
    );
  }

  Widget _buildStepSection(RecommendationStep step, int displayIndex) {
    final allProducts = [
      ...step.products,
      ...(_userAddedProducts[step.stepNumber] ?? []),
    ];
    final sortedProducts = _getSortedProducts(List<Product>.from(allProducts));

    for (final p in allProducts) {
      _productById[p.cosmeticId.toString()] = p;
    }

    final isMultiple = _multipleSelectionCategories.contains(step.categoryName);
    final isMandatory = _mandatoryCategoryNames.contains(step.categoryName);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 24, 16, 12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: S
                                .of(context)
                                .stepHeader(displayIndex, localizeCategory(context, step.categoryName)),
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Theme.of(context).colorScheme.onSurface,
                            ),
                          ),
                          if (isMandatory)
                            TextSpan(
                              text: ' *',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Theme.of(context).colorScheme.error,
                              ),
                            ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      "${isMandatory ? S.of(context).requiredStep : S.of(context).optionalStep} • ${isMultiple ? S.of(context).multipleAllowed : S.of(context).onlyOne}",
                      style: TextStyle(
                        fontSize: 12,
                        color: isMandatory
                            ? Theme.of(context).colorScheme.onSurface
                            : Theme.of(context).colorScheme.outline,
                      ),
                    ),
                  ],
                ),
              ),
              GestureDetector(
                onTap: () async {
                  final result = await context.push<Product>(
                    '/add-own-product',
                    extra: {
                      'stepNumber': step.stepNumber,
                      'categoryName': step.categoryName,
                    },
                  );
                  if (result != null) {
                    setState(() {
                      _productById[result.cosmeticId.toString()] = result;
                      _userAddedProducts[step.stepNumber] ??= [];
                      _userAddedProducts[step.stepNumber]!.add(result);
                      _selectedProducts[step.stepNumber] ??= {};
                      _selectedProducts[step.stepNumber]!.add(
                        result.cosmeticId.toString(),
                      );
                    });
                  }
                },
                child: Container(
                  width: 22,
                  height: 22,
                  margin: const EdgeInsets.only(left: 8, top: 2),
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
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 16),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 0.62,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
          ),
          itemCount: sortedProducts.length,
          itemBuilder: (context, index) {
            final product = sortedProducts[index];
            final isSelected =
                _selectedProducts[step.stepNumber]?.contains(
                  product.cosmeticId.toString(),
                ) ??
                false;

            return Stack(
              children: [
                GestureDetector(
                  onTap: () => context.push(
                    '/product-detail',
                    extra: product.cosmeticId,
                  ),
                  child: SelectableProductCard(
                    product: product,
                    isSelected: isSelected,
                    onTap: () {},
                  ),
                ),
                Positioned(
                  top: 8,
                  right: 8,
                  child: GestureDetector(
                    onTap: () =>
                        _toggleSelection(step.stepNumber, product, isMultiple),
                    child: Container(
                      width: 30,
                      height: 30,
                      decoration: BoxDecoration(
                        color: isSelected
                            ? Theme.of(context).colorScheme.onSurface
                            : Theme.of(
                                context,
                              ).colorScheme.surface.withOpacity(0.9),
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Theme.of(context).colorScheme.outline,
                            blurRadius: 3,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Icon(
                        isSelected ? Icons.check : Icons.add,
                        color: isSelected
                            ? Theme.of(context).colorScheme.surface
                            : Theme.of(context).colorScheme.onSurface,
                        size: 20,
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ],
    );
  }

  void _toggleSelection(int stepNumber, Product product, bool isMultiple) {
    setState(() {
      _selectedProducts[stepNumber] ??= {};
      final currentSet = _selectedProducts[stepNumber]!;
      final productId = product.cosmeticId.toString();

      if (currentSet.contains(productId)) {
        currentSet.remove(productId);
      } else {
        if (!isMultiple) {
          currentSet.clear();
        } else if (!_isUnlimitedType(product.type)) {
          currentSet.removeWhere((id) {
            final existing = _productById[id];
            return existing != null && existing.type == product.type;
          });
        }
        currentSet.add(productId);
      }
    });
  }

  List<Product> _getSortedProducts(List<Product> products) {
    if (_selectedPriceSort == null) return List.from(products);
    final sorted = List<Product>.from(products);
    sorted.sort((a, b) {
      final aPrice =
          double.tryParse(a.price.replaceAll(RegExp(r'[^\d.]'), '')) ?? 0;
      final bPrice =
          double.tryParse(b.price.replaceAll(RegExp(r'[^\d.]'), '')) ?? 0;
      return _selectedPriceSort == _sortPriceAsc
          ? aPrice.compareTo(bPrice)
          : bPrice.compareTo(aPrice);
    });
    return sorted;
  }

  void _applyRateSort(String rateSort) {
    final next = _selectedRateSort == rateSort ? _sortPopular : rateSort;
    setState(() {
      _selectedRateSort = next;
    });
    context.read<RecommendationBloc>().add(
      FetchRecommendationsEvent(sortBy: next, brandCountry: _selectedCountry),
    );
  }

  void _applyCountryFilter({String? country, bool clearCountry = false}) {
    setState(() {
      if (clearCountry) {
        _selectedCountry = null;
      } else if (country != null) {
        _selectedCountry = country;
      }
    });
    context.read<RecommendationBloc>().add(
      FetchRecommendationsEvent(
        sortBy: _selectedRateSort,
        brandCountry: _selectedCountry,
      ),
    );
  }

  void _applyPriceSort(String? priceSort) {
    setState(() {
      _selectedPriceSort = priceSort;
    });
  }

  Widget _buildFiltersRow(List<String> countries) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          if (countries.isNotEmpty) ...[
            _buildDropdownChip(
              context,
              label: _selectedCountry ?? 'Все страны',
              isActive: _selectedCountry != null,
              items: countries,
              onSelected: (val) {
                _applyCountryFilter(country: val, clearCountry: val == null);
              },
            ),
            const SizedBox(width: 8),
          ],
          _buildPriceDropdown(),
          const SizedBox(width: 8),
          _buildFilterChip(
            label: 'Популярные',
            isActive: _selectedRateSort == _sortPopular,
            onTap: () => _applyRateSort(_sortPopular),
          ),
          const SizedBox(width: 8),
          _buildFilterChip(
            label: 'Новинки',
            isActive: _selectedRateSort == _sortNew,
            onTap: () => _applyRateSort(_sortNew),
          ),
          const SizedBox(width: 8),
          _buildFilterChip(
            label: 'По рейтингу',
            isActive: _selectedRateSort == _sortRating,
            onTap: () => _applyRateSort(_sortRating),
          ),
        ],
      ),
    );
  }

  Widget _buildPriceDropdown() {
    final isActive = _selectedPriceSort != null;

    String label = 'Цена';
    if (_selectedPriceSort == _sortPriceDesc) label = 'По убыванию';
    if (_selectedPriceSort == _sortPriceAsc) label = 'По возрастанию';

    return Theme(
      data: Theme.of(context).copyWith(
        popupMenuTheme: PopupMenuThemeData(
          color: Theme.of(context).colorScheme.surface,
          surfaceTintColor: Colors.transparent,
        ),
      ),
      child: PopupMenuButton<String>(
        offset: const Offset(0, 40),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        onSelected: (val) {
          _applyPriceSort(val == _sortPriceDefault ? null : val);
        },
        itemBuilder: (context) => [
          PopupMenuItem(
            value: _sortPriceDefault,
            height: 40,
            child: Text(
              'По умолчанию',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
          ),
          PopupMenuItem(
            value: _sortPriceDesc,
            height: 40,
            child: Text(
              'По убыванию',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.normal,
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
          ),
          PopupMenuItem(
            value: _sortPriceAsc,
            height: 40,
            child: Text(
              'По возрастанию',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.normal,
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
          ),
        ],
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          height: 35,
          padding: const EdgeInsets.symmetric(horizontal: 14),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: isActive
                ? Theme.of(context).colorScheme.onSurface
                : Theme.of(context).colorScheme.surface,
            borderRadius: BorderRadius.circular(8),
            border: isActive
                ? null
                : Border.all(
                    color: Theme.of(context).colorScheme.outline,
                    width: 1,
                  ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                label,
                style: TextStyle(
                  color: isActive
                      ? Theme.of(context).colorScheme.surface
                      : Theme.of(context).colorScheme.onSurface,
                  fontSize: 13,
                  fontWeight: isActive ? FontWeight.w500 : FontWeight.normal,
                ),
              ),
              const SizedBox(width: 4),
              Icon(
                Icons.keyboard_arrow_down,
                size: 16,
                color: isActive
                    ? Theme.of(context).colorScheme.surface
                    : Theme.of(context).colorScheme.onSurface,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDropdownChip(
    BuildContext context, {
    required String label,
    required bool isActive,
    required List<String> items,
    required Function(String?) onSelected,
  }) {
    if (items.isEmpty) return const SizedBox.shrink();

    return Theme(
      data: Theme.of(context).copyWith(
        popupMenuTheme: PopupMenuThemeData(
          color: Theme.of(context).colorScheme.surface,
          surfaceTintColor: Colors.transparent,
        ),
      ),
      child: PopupMenuButton<String>(
        offset: const Offset(0, 40),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        onSelected: (val) => onSelected(val == _countryAll ? null : val),
        itemBuilder: (context) {
          final menuItems = <PopupMenuEntry<String>>[
            PopupMenuItem(
              value: _countryAll,
              height: 40,
              child: Text(
                'Все страны',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
            ),
          ];

          menuItems.addAll(
            items.map(
              (item) => PopupMenuItem(
                value: item,
                height: 40,
                child: Text(
                  item,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.normal,
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                ),
              ),
            ),
          );

          return menuItems;
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          height: 35,
          padding: const EdgeInsets.symmetric(horizontal: 14),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: isActive
                ? Theme.of(context).colorScheme.onSurface
                : Theme.of(context).colorScheme.surface,
            borderRadius: BorderRadius.circular(8),
            border: isActive
                ? null
                : Border.all(
                    color: Theme.of(context).colorScheme.outline,
                    width: 1,
                  ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Flexible(
                child: Text(
                  label,
                  style: TextStyle(
                    color: isActive
                        ? Theme.of(context).colorScheme.surface
                        : Theme.of(context).colorScheme.onSurface,
                    fontSize: 13,
                    fontWeight: isActive ? FontWeight.w500 : FontWeight.normal,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(width: 4),
              Icon(
                Icons.keyboard_arrow_down,
                size: 16,
                color: isActive
                    ? Theme.of(context).colorScheme.surface
                    : Theme.of(context).colorScheme.onSurface,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFilterChip({
    required String label,
    required bool isActive,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        height: 35,
        alignment: Alignment.center,
        padding: const EdgeInsets.symmetric(horizontal: 14),
        decoration: BoxDecoration(
          color: isActive
              ? Theme.of(context).colorScheme.onSurface
              : Theme.of(context).colorScheme.surface,
          borderRadius: BorderRadius.circular(8),
          border: isActive
              ? null
              : Border.all(
                  color: Theme.of(context).colorScheme.outline,
                  width: 1,
                ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isActive
                ? Theme.of(context).colorScheme.surface
                : Theme.of(context).colorScheme.onSurface,
            fontSize: 13,
            fontWeight: isActive ? FontWeight.w500 : FontWeight.normal,
          ),
        ),
      ),
    );
  }
}
