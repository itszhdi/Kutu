import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:kutu_frontend/features/search/UI/bloc/search/search_bloc.dart';
import 'package:kutu_frontend/features/product/UI/widgets/product_card.dart';
import 'package:kutu_frontend/features/search/data/models/filter_params_model.dart';
import 'package:kutu_frontend/shared/widgets/app_bar.dart';
import 'package:kutu_frontend/generated/l10n.dart';
import 'package:kutu_frontend/shared/locale/locale_cubit.dart';

class SolidSearchBar extends StatelessWidget {
  final ValueChanged<String> onChanged;
  final VoidCallback? onFilterTap;
  final VoidCallback? onResetTap;
  final bool hasActiveFilters;

  const SolidSearchBar({
    super.key,
    required this.onChanged,
    this.onFilterTap,
    this.onResetTap,
    this.hasActiveFilters = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(10.0),
        boxShadow: [
          BoxShadow(
            color: Theme.of(context).colorScheme.onSurface.withOpacity(0.1),
            blurRadius: 10,
            spreadRadius: 1,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: TextField(
        onChanged: onChanged,
        style: TextStyle(
          color: Theme.of(context).colorScheme.onSurface,
          fontSize: 16.0,
        ),
        cursorColor: Theme.of(context).colorScheme.outline,
        decoration: InputDecoration(
          hintText: S.of(context).searchLabel,
          contentPadding: const EdgeInsets.symmetric(vertical: 20.0),
          prefixIcon: Padding(
            padding: EdgeInsets.only(left: 18.0, right: 8.0),
            child: Icon(
              Icons.search,
              color: Theme.of(context).colorScheme.onSurface,
              size: 24.0,
            ),
          ),
          suffixIcon: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (hasActiveFilters)
                Padding(
                  padding: const EdgeInsets.only(right: 8.0),
                  child: GestureDetector(
                    onTap: onResetTap,
                    child: Icon(
                      Icons.close,
                      color: Theme.of(context).colorScheme.outline,
                      size: 30.0,
                    ),
                  ),
                ),

              Padding(
                padding: const EdgeInsets.only(right: 10.0),
                child: GestureDetector(
                  onTap: onFilterTap,
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Container(
                        width: 45.0,
                        height: 45.0,
                        decoration: BoxDecoration(
                          color: Theme.of(context).colorScheme.onSurface,
                          borderRadius: BorderRadius.circular(10.0),
                        ),
                        child: Icon(
                          Icons.sort_outlined,
                          color: Theme.of(context).colorScheme.surface,
                          size: 24.0,
                        ),
                      ),
                      if (hasActiveFilters)
                        Positioned(
                          top: -2,
                          right: -2,
                          child: Container(
                            width: 12,
                            height: 12,
                            decoration: BoxDecoration(
                              color: Theme.of(context).colorScheme.error,
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: Theme.of(context).colorScheme.surface,
                                width: 2,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          filled: false,
          border: InputBorder.none,
          focusedBorder: InputBorder.none,
          enabledBorder: InputBorder.none,
        ),
      ),
    );
  }
}

class SearchView extends StatelessWidget {
  const SearchView({super.key});

  @override
  Widget build(BuildContext context) {
    final searchBloc = context.read<SearchBloc>();

    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      appBar: const CustomAppBar(),
      body: BlocListener<LocaleCubit, Locale>(
        listener: (context, _) =>
            searchBloc.add(SearchInitialized()),
        child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: BlocBuilder<SearchBloc, SearchState>(
              builder: (context, state) {
                bool hasActiveFilters = false;
                FilterParamsModel? currentFilters;

                if (state is SearchSuccess) {
                  currentFilters = state.activeFilters;
                } else if (state is SearchLoading) {
                  currentFilters = state.activeFilters;
                } else if (state is SearchFailure) {
                  currentFilters = state.activeFilters;
                }

                if (currentFilters != null) {
                  hasActiveFilters = !currentFilters.isDefault;
                }

                return SolidSearchBar(
                  hasActiveFilters: hasActiveFilters,
                  onChanged: (query) {
                    searchBloc.add(SearchQueryChanged(query));
                  },
                  onResetTap: () {
                    searchBloc.add(
                      SearchFilterApplied(FilterParamsModel.empty()),
                    );
                  },
                  onFilterTap: () async {
                    final result = await context.pushNamed(
                      'filter',
                      extra: currentFilters,
                    );
                    if (result != null && result is FilterParamsModel) {
                      searchBloc.add(SearchFilterApplied(result));
                    }
                  },
                );
              },
            ),
          ),
          Expanded(
            child: BlocBuilder<SearchBloc, SearchState>(
              builder: (context, state) {
                if (state is SearchLoading) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (state is SearchSuccess) {
                  if (state.filteredProducts.isEmpty) {
                    return Center(
                      child: Text(
                        S.of(context).nothingFound,
                        style: TextStyle(
                          fontSize: 16,
                          color: Theme.of(context).colorScheme.onSurface,
                        ),
                      ),
                    );
                  }

                  return GridView.builder(
                    padding: const EdgeInsets.only(
                      left: 21.0,
                      right: 21.0,
                      top: 12.0,
                      bottom: 125.0,
                    ),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 12.0,
                          mainAxisSpacing: 12.0,
                          childAspectRatio: 0.7,
                        ),
                    itemCount: state.filteredProducts.length,
                    itemBuilder: (context, index) {
                      return ProductCard(
                        product: state.filteredProducts[index],
                      );
                    },
                  );
                }

                if (state is SearchFailure) {
                  return Center(
                    child: Text(
                      S.of(context).searchError(state.error),
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.error,
                      ),
                    ),
                  );
                }

                return Center(
                  child: Text(
                    S.of(context).loadingProducts,
                    style: TextStyle(
                      fontSize: 16,
                      color: Theme.of(context).colorScheme.onSurface,
                    ),
                  ),
                );
              },
            ),
          ),
        ],
        ),
      ),
    );
  }
}
