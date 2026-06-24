import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kutu_frontend/core/DI/injection_container.dart';
import 'package:kutu_frontend/features/product/UI/bloc/product_bloc.dart';
import 'package:kutu_frontend/features/product/UI/view/brand_detail_view.dart';
import 'package:kutu_frontend/generated/l10n.dart';

class BrandDetailPage extends StatelessWidget {
  final int brandId;

  const BrandDetailPage({super.key, required this.brandId});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          sl<ProductBloc>()..add(BrandFetchedById(brandId)),
      child: BlocBuilder<ProductBloc, ProductState>(
        builder: (context, state) {
          if (state is ProductLoading || state is ProductInitial) {
            return Scaffold(
              backgroundColor: Theme.of(context).colorScheme.surface,
              body: Center(
                child: CircularProgressIndicator(
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
            );
          }

          if (state is BrandDetailSuccess) {
            return BrandDetailView(brand: state.brand, brandId: brandId);
          }

          if (state is ProductFailure) {
            return Scaffold(
              appBar: AppBar(),
              body: Center(
                child: Text(S.of(context).loadingError(state.message)),
              ),
            );
          }

          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        },
      ),
    );
  }
}
