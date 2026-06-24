import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kutu_frontend/core/DI/injection_container.dart';
import 'package:kutu_frontend/features/product/UI/bloc/product_bloc.dart';
import 'package:kutu_frontend/features/product/UI/widgets/product_carousel.dart';
import 'package:kutu_frontend/generated/l10n.dart';

class SimilarProductsSection extends StatelessWidget {
  final int cosmeticId;

  const SimilarProductsSection({super.key, required this.cosmeticId});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          sl<ProductBloc>()..add(SimilarProductsFetched(cosmeticId)),
      child: BlocBuilder<ProductBloc, ProductState>(
        builder: (context, state) {
          // Hide the whole section unless we actually have similar products
          // to show. While loading or on failure / empty result, render nothing.
          if (state is! SimilarProductsSuccess || state.products.isEmpty) {
            return const SizedBox.shrink();
          }
          return ProductCarousel(
            title: S.of(context).youMightLike,
            isLoading: false,
            errorMessage: null,
            products: state.products,
          );
        },
      ),
    );
  }
}
