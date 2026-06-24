import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kutu_frontend/features/account/UI/bloc/likes/favorites_bloc.dart';
import 'package:kutu_frontend/features/product/UI/widgets/product_card.dart';
import 'package:kutu_frontend/shared/widgets/app_bar.dart';
import 'package:kutu_frontend/generated/l10n.dart';

class FavoritesPage extends StatelessWidget {
  const FavoritesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      appBar: LayerAppBar(title: S.of(context).favoritesTitle),
      body: BlocBuilder<FavoritesBloc, FavoritesState>(
        builder: (context, state) {
          if (state is FavoritesLoading) {
            return Center(
              child: CircularProgressIndicator(
                color: Theme.of(context).colorScheme.onSurface,
              ),
            );
          }

          if (state is FavoritesError) {
            return Center(child: Text(state.message));
          }

          if (state is FavoritesLoaded) {
            return Column(
              children: [
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  child: Row(
                    children: [
                      _buildDropdownChip(
                        context,
                        label: state.selectedBrand ?? S.of(context).brandLabel,
                        isActive: state.selectedBrand != null,
                        items: state.availableBrands,
                        onSelected: (val) {
                          context.read<FavoritesBloc>().add(
                            UpdateFavoritesFilter(brand: val),
                          );
                        },
                      ),
                      const SizedBox(width: 8),

                      _buildDropdownChip(
                        context,
                        label: state.selectedCategory ?? S.of(context).purposeLabel,
                        isActive: state.selectedCategory != null,
                        items: state.availableCategories,
                        onSelected: (val) {
                          context.read<FavoritesBloc>().add(
                            UpdateFavoritesFilter(category: val),
                          );
                        },
                      ),
                      const SizedBox(width: 8),

                      _buildSortChip(
                        context,
                        label: S.of(context).sortByPriceDesc,
                        isActive: state.sortType == FavoritesSortType.priceDesc,
                        onTap: () {
                          final newType =
                              state.sortType == FavoritesSortType.priceDesc
                              ? FavoritesSortType.none
                              : FavoritesSortType.priceDesc;
                          context.read<FavoritesBloc>().add(
                            UpdateFavoritesFilter(sortType: newType),
                          );
                        },
                      ),
                      const SizedBox(width: 8),

                      _buildSortChip(
                        context,
                        label: S.of(context).sortByPriceAsc,
                        isActive: state.sortType == FavoritesSortType.priceAsc,
                        onTap: () {
                          final newType =
                              state.sortType == FavoritesSortType.priceAsc
                              ? FavoritesSortType.none
                              : FavoritesSortType.priceAsc;
                          context.read<FavoritesBloc>().add(
                            UpdateFavoritesFilter(sortType: newType),
                          );
                        },
                      ),
                    ],
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16.0,
                    vertical: 8.0,
                  ),
                  child: Row(
                    children: [
                      Text(
                        S.of(context).productsCount(state.displayProducts.length),
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                ),

                Expanded(
                  child: state.displayProducts.isEmpty
                      ? Center(
                          child: Text(S.of(context).noProductsMatchFilters),
                        )
                      : GridView.builder(
                          padding: const EdgeInsets.only(
                            left: 16, // вместо horizontal
                            right: 16, // вместо horizontal
                            top: 10, // вместо vertical
                            bottom: 100, // ваш отступ снизу
                          ),
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                childAspectRatio: 0.60,
                                crossAxisSpacing: 16,
                                mainAxisSpacing: 16,
                              ),
                          itemCount: state.displayProducts.length,
                          itemBuilder: (context, index) {
                            return ProductCard(
                              product: state.displayProducts[index],
                            );
                          },
                        ),
                ),
              ],
            );
          }
          return const SizedBox();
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
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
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

  Widget _buildDropdownChip(
    BuildContext context, {
    required String label,
    required bool isActive,
    required List<String> items,
    required Function(String) onSelected,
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
        onSelected: onSelected,
        itemBuilder: (context) {
          final menuItems = <PopupMenuEntry<String>>[
            PopupMenuItem(
              value: '',
              height: 40,
              child: Text(
                S.of(context).allFilter,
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
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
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
}
