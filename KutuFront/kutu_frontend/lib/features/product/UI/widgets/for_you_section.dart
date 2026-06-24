import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kutu_frontend/core/DI/injection_container.dart';
import 'package:kutu_frontend/features/product/UI/bloc/product_bloc.dart';
import 'package:kutu_frontend/features/product/UI/widgets/product_carousel.dart';
import 'package:kutu_frontend/generated/l10n.dart';
import 'package:kutu_frontend/shared/locale/locale_cubit.dart';

class ForYouProductsSection extends StatelessWidget {
  const ForYouProductsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<ProductBloc>()..add(ForYouProductsFetched()),
      child: BlocListener<LocaleCubit, Locale>(
        listener: (context, _) =>
            context.read<ProductBloc>().add(ForYouProductsFetched()),
        child: BlocBuilder<ProductBloc, ProductState>(
          builder: (context, state) {
            return ProductCarousel(
              title: S.of(context).forYouSection,
              isLoading: state is ProductLoading,
              errorMessage: state is ProductFailure ? state.message : null,
              products: state is ForYouProductsSuccess ? state.products : [],
            );
          },
        ),
      ),
    );
  }
}
