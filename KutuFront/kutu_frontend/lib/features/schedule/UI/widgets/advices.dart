import 'package:flutter/material.dart';
import 'package:kutu_frontend/features/product/domain/entities/product.dart';
import 'package:kutu_frontend/features/schedule/domain/entities/advice_responce.dart';
import 'package:kutu_frontend/features/product/UI/widgets/product_card.dart';
import 'package:kutu_frontend/generated/l10n.dart';

class WeatherCareWidget extends StatelessWidget {
  final DailyTipsResponseModel data;

  const WeatherCareWidget({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    if (data.tips.isEmpty && data.recommendedProducts.isEmpty) {
      return const SizedBox.shrink();
    }

    final mainTip = data.tips.isNotEmpty
        ? data.tips.first
        : S.of(context).skinCareReminder;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: Text(
            S.of(context).tipsLabel,
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
        ),

        Container(
          padding: const EdgeInsets.only(
            top: 20,
            left: 20,
            right: 20,
            bottom: 10,
          ),
          margin: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surface,
            borderRadius: BorderRadius.circular(8),
            boxShadow: [
              BoxShadow(
                color: Theme.of(
                  context,
                ).colorScheme.onSurface.withOpacity(0.05),
                blurRadius: 10,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                S.of(context).todayTemperature('${data.tempCelsius > 0 ? '+' : ''}${data.tempCelsius.toStringAsFixed(1)}'),
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 8),

              Text(
                mainTip,
                style: TextStyle(
                  fontSize: 13,
                  color: Theme.of(context).colorScheme.onSurface,
                  height: 1.4,
                ),
              ),

              const SizedBox(height: 20),

              if (data.recommendedProducts.isNotEmpty) ...[
                Text(
                  S.of(context).recommendedProducts,
                  style: TextStyle(
                    fontSize: 16,
                    color: Theme.of(context).colorScheme.outline,
                  ),
                ),
                const SizedBox(height: 12),

                SizedBox(
                  height: 235,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    clipBehavior: Clip.none,
                    itemCount: data.recommendedProducts.length,
                    itemBuilder: (context, index) {
                      final item = data.recommendedProducts[index];

                      final product = Product(
                        cosmeticId: item.cosmeticId,
                        productName: item.productName,
                        brand: item.brand,
                        brandId: item.brandId,
                        photo: item.photo,
                        price: item.price,
                        category: item.category,
                        description: item.description,
                        type: item.type,
                      );

                      return Container(
                        width: 160,
                        margin: const EdgeInsets.only(right: 16, bottom: 10),
                        child: ProductCard(product: product),
                      );
                    },
                  ),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}
