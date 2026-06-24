import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:kutu_frontend/features/search/UI/bloc/filter/filter_bloc.dart';
import 'package:kutu_frontend/features/search/data/models/filter_params_model.dart';
import 'package:kutu_frontend/shared/widgets/app_bar.dart';
import 'package:kutu_frontend/shared/widgets/custom_dropdown_field.dart';
import 'package:kutu_frontend/shared/widgets/main_button.dart';
import 'package:kutu_frontend/generated/l10n.dart';

class FilterView extends StatefulWidget {
  final FilterParamsModel? initialParams;

  const FilterView({super.key, this.initialParams});

  @override
  State<FilterView> createState() => _FilterViewState();
}

class _FilterViewState extends State<FilterView> {
  String? _selectedBrand;
  String? _selectedSkinType;
  String? _selectedCategory;
  String? _selectedPurpose;
  double? _selectedRatingValue;
  int? _selectedAgeValue;
  bool _isPopular = false;

  RangeValues _currentPriceRange = const RangeValues(0, 100000);

  // Константы
  final double _minPriceLimit = 0;
  final double _maxPriceLimit = 100000;
  List<String> _brands = [];
  List<String> _skinTypes = [];
  List<String> _categories = [];

  @override
  void initState() {
    super.initState();
    _initializeValues();
  }

  void _initializeValues() {
    final params = widget.initialParams;
    if (params != null) {
      if (params.brands != null && params.brands!.isNotEmpty) {
        _selectedBrand = params.brands!.first;
      }
      if (params.categories != null && params.categories!.isNotEmpty) {
        _selectedCategory = params.categories!.first;
      }
      if (params.skinTypes != null && params.skinTypes!.isNotEmpty) {
        _selectedSkinType = params.skinTypes!.first;
      }
      _selectedPurpose = params.purpose;

      _selectedAgeValue = params.age;

      double start = params.minPrice?.toDouble() ?? _minPriceLimit;
      double end = params.maxPrice?.toDouble() ?? _maxPriceLimit;
      if (start < _minPriceLimit) start = _minPriceLimit;
      if (end > _maxPriceLimit) end = _maxPriceLimit;
      if (start > end) start = end;

      _currentPriceRange = RangeValues(start, end);
      _isPopular = params.isPopular;
      _selectedRatingValue = params.minRating;
    }
  }

  @override
  void dispose() {
    super.dispose();
  }

  void _onApplyFilters() {
    final params = FilterParamsModel(
      brands: _selectedBrand != null ? [_selectedBrand!] : null,
      categories: _selectedCategory != null ? [_selectedCategory!] : null,
      skinTypes: _selectedSkinType != null ? [_selectedSkinType!] : null,
      purpose: _selectedPurpose,
      age: _selectedAgeValue,
      minPrice: _currentPriceRange.start.toInt(),
      maxPrice: _currentPriceRange.end.toInt(),
      isPopular: _isPopular,
      minRating: _selectedRatingValue,
    );
    context.pop(params);
  }

  @override
  Widget build(BuildContext context) {
    final filterAny = S.of(context).filterAny;
    final filterUnder20 = S.of(context).filterUnder20;

    final Map<String, double?> ratingMap = {
      filterAny: null,
      '3.0+': 3.0,
      '4.0+': 4.0,
      '4.5+': 4.5,
      '5.0': 5.0,
    };

    final Map<String, int?> ageMap = {
      filterAny: null,
      filterUnder20: 14,
      '20+': 20,
      '35+': 35,
    };

    final ratingDisplay = ratingMap.entries
        .firstWhere(
          (e) => e.value == _selectedRatingValue,
          orElse: () => ratingMap.entries.first,
        )
        .key;

    final ageDisplay = ageMap.entries
        .firstWhere(
          (e) => e.value == _selectedAgeValue,
          orElse: () => ageMap.entries.first,
        )
        .key;

    return Scaffold(
      appBar: LayerAppBar(title: S.of(context).filtersTitle),
      body: BlocBuilder<FilterBloc, FilterState>(
        builder: (context, state) {
          if (state is FilterOptionsLoaded) {
            _brands = state.brands;
            _categories = state.categories;
            _skinTypes = state.skinTypes;
          }

          if (state is FilterLoading && _brands.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }

          return Stack(
            children: [
              SingleChildScrollView(
                padding: const EdgeInsets.only(bottom: 40),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: 20.0,
                    horizontal: 25.0,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            S.of(context).priceLabel,
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                          Text(
                            '${_currentPriceRange.start.round()} - ${_currentPriceRange.end.round()}',
                            style: const TextStyle(fontSize: 12),
                          ),
                        ],
                      ),
                      RangeSlider(
                        values: _currentPriceRange,
                        min: _minPriceLimit,
                        max: _maxPriceLimit,
                        divisions: 100,
                        activeColor: Theme.of(context).colorScheme.onSurface,
                        inactiveColor: Theme.of(
                          context,
                        ).colorScheme.outline.withOpacity(0.3),
                        labels: RangeLabels(
                          _currentPriceRange.start.round().toString(),
                          _currentPriceRange.end.round().toString(),
                        ),
                        onChanged: (RangeValues values) {
                          setState(() {
                            _currentPriceRange = values;
                          });
                        },
                      ),
                      const SizedBox(height: 16),
                      // --- Brand ---
                      CustomDropdownField(
                        labelText: S.of(context).brandLabel,
                        value: _selectedBrand,
                        items: _brands,
                        onChanged: (val) =>
                            setState(() => _selectedBrand = val),
                      ),
                      const SizedBox(height: 16),

                      // --- Category ---
                      CustomDropdownField(
                        labelText: S.of(context).purposeLabel,
                        value: _selectedCategory,
                        items: _categories,
                        onChanged: (val) =>
                            setState(() => _selectedCategory = val),
                      ),
                      const SizedBox(height: 16),

                      // --- Skin Type ---
                      CustomDropdownField(
                        labelText: S.of(context).skinTypeLabel,
                        value: _skinTypes.contains(_selectedSkinType)
                            ? _selectedSkinType
                            : null,
                        items: _skinTypes,
                        onChanged: (val) =>
                            setState(() => _selectedSkinType = val),
                      ),
                      const SizedBox(height: 16),

                      CustomDropdownField(
                        labelText: S.of(context).ageLabel,
                        value: ageDisplay,
                        items: ageMap.keys.toList(),
                        onChanged: (val) =>
                            setState(() => _selectedAgeValue = ageMap[val]),
                      ),
                      const SizedBox(height: 24),

                      CustomDropdownField(
                        labelText: S.of(context).ratingLabel,
                        value: ratingDisplay,
                        items: ratingMap.keys.toList(),
                        onChanged: (val) =>
                            setState(() => _selectedRatingValue = ratingMap[val]),
                      ),
                      const SizedBox(height: 16),

                      SwitchListTile(
                        contentPadding: EdgeInsets.zero,
                        title: Text(
                          S.of(context).onlyPopular,
                          style: const TextStyle(fontSize: 16),
                        ),
                        activeColor: Theme.of(context).colorScheme.surface,
                        activeTrackColor: Theme.of(
                          context,
                        ).colorScheme.onSurface,
                        trackOutlineColor: MaterialStateProperty.resolveWith(
                          (states) => states.contains(MaterialState.selected)
                              ? Colors.transparent
                              : null,
                        ),
                        value: _isPopular,
                        onChanged: (bool value) {
                          setState(() {
                            _isPopular = value;
                          });
                        },
                      ),

                      const SizedBox(height: 140),

                      SizedBox(
                        width: double.infinity,
                        child: state is FilterLoading
                            ? const Center(child: CircularProgressIndicator())
                            : MainButton(
                                text: S.of(context).applyButton,
                                onPressed: _onApplyFilters,
                              ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
