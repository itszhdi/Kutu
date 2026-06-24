import 'package:flutter/material.dart';
import 'package:kutu_frontend/features/product/domain/entities/product.dart';
import 'package:kutu_frontend/features/product/UI/widgets/product_card.dart';
import 'package:kutu_frontend/generated/l10n.dart';

class ProductCarousel extends StatelessWidget {
  final String title;
  final List<Product> products;
  final bool isLoading;
  final String? errorMessage;
  final Widget? trailing;

  const ProductCarousel({
    super.key,
    required this.title,
    required this.products,
    this.isLoading = false,
    this.errorMessage,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              if (trailing != null) trailing!,
            ],
          ),
        ),
        const SizedBox(height: 15),
        SizedBox(height: 280, child: _buildContent(context)),
      ],
    );
  }

  Widget _buildContent(BuildContext context) {
    if (isLoading) {
      return Center(
        child: CircularProgressIndicator(
          color: Theme.of(context).colorScheme.onSurface,
        ),
      );
    }

    if (errorMessage != null) {
      return Center(child: Text(errorMessage!, textAlign: TextAlign.center));
    }

    if (products.isEmpty) {
      return Center(child: Text(S.of(context).productsNotFound));
    }

    return ListView.separated(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      clipBehavior: Clip.none,
      scrollDirection: Axis.horizontal,
      itemCount: products.length,
      separatorBuilder: (context, index) => const SizedBox(width: 15),
      itemBuilder: (context, index) {
        return SizedBox(
          width: 178,
          child: ProductCard(product: products[index]),
        );
      },
    );
  }
}
