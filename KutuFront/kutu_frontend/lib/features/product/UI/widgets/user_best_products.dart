import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kutu_frontend/features/product/UI/bloc/product_bloc.dart';
import 'package:kutu_frontend/features/product/UI/widgets/product_carousel.dart';
import 'package:kutu_frontend/generated/l10n.dart';
import 'package:kutu_frontend/shared/locale/locale_cubit.dart';

class UserBestProductsSection extends StatefulWidget {
  const UserBestProductsSection({super.key});

  @override
  State<UserBestProductsSection> createState() =>
      _UserBestProductsSectionState();
}

class _UserBestProductsSectionState extends State<UserBestProductsSection> {
  @override
  void initState() {
    super.initState();
    context.read<ProductBloc>().add(UserBestProductsFetched());
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<LocaleCubit, Locale>(
      listener: (context, _) {
        context.read<ProductBloc>().add(UserBestProductsFetched());
      },
      child: BlocBuilder<ProductBloc, ProductState>(
        buildWhen: (previous, current) =>
            current is UserBestProductsSuccess ||
            current is ProductLoading ||
            current is ProductFailure,
        builder: (context, state) {
          if (state is UserBestProductsSuccess && state.products.isEmpty) {
            return const SizedBox.shrink();
          }

          return ProductCarousel(
            isLoading: state is ProductLoading,
            errorMessage: state is ProductFailure ? state.message : null,
            products: state is UserBestProductsSuccess ? state.products : [],
            title: S.of(context).yourBestProducts,
          );
        },
      ),
    );
  }
}
