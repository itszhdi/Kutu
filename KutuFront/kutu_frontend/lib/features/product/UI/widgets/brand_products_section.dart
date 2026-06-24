import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kutu_frontend/core/DI/injection_container.dart';
import 'package:kutu_frontend/features/product/UI/bloc/product_bloc.dart';
import 'package:kutu_frontend/features/product/UI/widgets/product_card.dart';
import 'package:kutu_frontend/features/product/domain/entities/product.dart';
import 'package:kutu_frontend/generated/l10n.dart';

enum _PriceSort { none, asc, desc }

class BrandProductsSection extends StatefulWidget {
  final int brandId;

  const BrandProductsSection({super.key, required this.brandId});

  @override
  State<BrandProductsSection> createState() => _BrandProductsSectionState();
}

class _BrandProductsSectionState extends State<BrandProductsSection> {
  List<Product> _allProducts = [];
  String? _selectedCategory;
  int? _selectedAge;
  _PriceSort _priceSort = _PriceSort.none;

  List<String> get _categories {
    final seen = <String>{};
    final result = <String>[];
    for (final p in _allProducts) {
      if (seen.add(p.category)) result.add(p.category);
    }
    result.sort();
    return result;
  }

  double _parsePrice(Product p) =>
      double.tryParse(p.price.replaceAll(RegExp(r'[^\d.]'), '')) ?? 0;

  List<Product> get _filtered {
    var list = _allProducts;

    if (_selectedCategory != null) {
      list = list.where((p) => p.category == _selectedCategory).toList();
    }
    if (_selectedAge != null) {
      list = list
          .where((p) => p.age != null && p.age! >= _selectedAge!)
          .toList();
    }
    if (_priceSort != _PriceSort.none) {
      list = List.from(list)
        ..sort(
          (a, b) => _priceSort == _PriceSort.asc
              ? _parsePrice(a).compareTo(_parsePrice(b))
              : _parsePrice(b).compareTo(_parsePrice(a)),
        );
    }

    return list;
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    final Map<String, int?> ageOptions = {
      S.of(context).filterAny: null,
      S.of(context).filterUnder20: 14,
      '20+': 20,
      '35+': 35,
    };

    final ageLabel = ageOptions.entries
        .firstWhere(
          (e) => e.value == _selectedAge,
          orElse: () => ageOptions.entries.first,
        )
        .key;

    return BlocProvider(
      create: (_) =>
          sl<ProductBloc>()..add(BrandProductsFetched(widget.brandId)),
      child: BlocConsumer<ProductBloc, ProductState>(
        listener: (context, state) {
          if (state is BrandProductsSuccess) {
            setState(() => _allProducts = state.products);
          }
        },
        builder: (context, state) {
          if (state is ProductLoading || state is ProductInitial) {
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 30),
              child: Center(
                child: CircularProgressIndicator(color: colors.onSurface),
              ),
            );
          }

          if (state is ProductFailure) {
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 20),
              child: Text(
                S.of(context).searchError(state.message),
                style: TextStyle(color: colors.error),
              ),
            );
          }

          if (state is BrandProductsSuccess || _allProducts.isNotEmpty) {
            final filtered = _filtered;

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.baseline,
                  textBaseline: TextBaseline.alphabetic,
                  children: [
                    Text(
                      S.of(context).productsLabel,
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: colors.onSurface,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      '(${_allProducts.length})',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: colors.outline,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 12),

                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      if (_categories.isNotEmpty) ...[
                        _buildDropdownChip(
                          context,
                          label:
                              _selectedCategory ?? S.of(context).purposeLabel,
                          isActive: _selectedCategory != null,
                          items: _categories,
                          onSelected: (val) => setState(
                            () => _selectedCategory = val.isEmpty ? null : val,
                          ),
                        ),
                        const SizedBox(width: 8),
                      ],
                      _buildDropdownChip(
                        context,
                        label: _selectedAge == null
                            ? S.of(context).ageLabel
                            : ageLabel,
                        isActive: _selectedAge != null,
                        items: ageOptions.keys.toList(),
                        onSelected: (val) =>
                            setState(() => _selectedAge = ageOptions[val]),
                      ),
                      const SizedBox(width: 8),
                      _buildSortChip(
                        context,
                        label: S.of(context).sortByPriceDesc,
                        isActive: _priceSort == _PriceSort.desc,
                        onTap: () => setState(
                          () => _priceSort = _priceSort == _PriceSort.desc
                              ? _PriceSort.none
                              : _PriceSort.desc,
                        ),
                      ),
                      const SizedBox(width: 8),
                      _buildSortChip(
                        context,
                        label: S.of(context).sortByPriceAsc,
                        isActive: _priceSort == _PriceSort.asc,
                        onTap: () => setState(
                          () => _priceSort = _priceSort == _PriceSort.asc
                              ? _PriceSort.none
                              : _PriceSort.asc,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 12),

                Text(
                  S.of(context).productsCount(filtered.length),
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),

                const SizedBox(height: 12),

                if (filtered.isEmpty)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 20),
                    child: Text(
                      S.of(context).noProductsMatchFilters,
                      style: TextStyle(color: colors.outline),
                    ),
                  )
                else
                  GridView.count(
                    crossAxisCount: 2,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    childAspectRatio: 0.7,
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                    children: filtered
                        .map((p) => ProductCard(product: p))
                        .toList(),
                  ),
              ],
            );
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }

  Widget _buildSortChip(
    BuildContext context, {
    required String label,
    required bool isActive,
    required VoidCallback onTap,
  }) {
    final colors = Theme.of(context).colorScheme;
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: isActive ? colors.onSurface : colors.surface,
          borderRadius: BorderRadius.circular(8),
          border: isActive ? null : Border.all(color: colors.outline, width: 1),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isActive ? colors.surface : colors.onSurface,
            fontSize: 13,
            fontWeight: isActive ? FontWeight.w500 : FontWeight.normal,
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
    required Function(String) onSelected,
  }) {
    final colors = Theme.of(context).colorScheme;
    return Theme(
      data: Theme.of(context).copyWith(
        popupMenuTheme: PopupMenuThemeData(
          color: colors.surface,
          surfaceTintColor: Colors.transparent,
        ),
      ),
      child: PopupMenuButton<String>(
        offset: const Offset(0, 40),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        onSelected: onSelected,
        itemBuilder: (_) => [
          PopupMenuItem(
            value: '',
            height: 40,
            child: Text(
              S.of(context).allFilter,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: colors.onSurface,
              ),
            ),
          ),
          ...items.map(
            (item) => PopupMenuItem(
              value: item,
              height: 40,
              child: Text(
                item,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.normal,
                  color: colors.onSurface,
                ),
              ),
            ),
          ),
        ],
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(
            color: isActive ? colors.onSurface : colors.surface,
            borderRadius: BorderRadius.circular(8),
            border: isActive
                ? null
                : Border.all(color: colors.outline, width: 1),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Flexible(
                child: Text(
                  label,
                  style: TextStyle(
                    color: isActive ? colors.surface : colors.onSurface,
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
                color: isActive ? colors.surface : colors.onSurface,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
