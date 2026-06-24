import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:kutu_frontend/features/account/UI/bloc/likes/favorites_bloc.dart';
import 'package:kutu_frontend/features/product/UI/widgets/product_carousel.dart';
import 'package:kutu_frontend/generated/l10n.dart';

class FavoritesCarouselWidget extends StatelessWidget {
  const FavoritesCarouselWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FavoritesBloc, FavoritesState>(
      builder: (context, state) {
        if (state is! FavoritesLoaded || state.originalProducts.isEmpty) {
          return const SizedBox.shrink();
        }

        final displayProducts = state.originalProducts.take(5).toList();

        return ProductCarousel(
          title: S.of(context).favoritesTitle,
          products: displayProducts,
          trailing: InkWell(
            onTap: () {
              context.pushNamed('likes');
            },
            borderRadius: BorderRadius.circular(4),
            child: Padding(
              padding: const EdgeInsets.only(left: 8.0, top: 4.0, bottom: 4.0),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(S.of(context).viewButton, style: const TextStyle(fontSize: 14)),
                  SizedBox(width: 4),
                  Icon(
                    Icons.chevron_right,
                    size: 20,
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
