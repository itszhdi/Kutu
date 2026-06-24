import 'package:flutter/material.dart';
import 'package:kutu_frontend/features/product/UI/widgets/brand_products_section.dart';
import 'package:kutu_frontend/features/product/domain/entities/brand.dart';
import 'package:kutu_frontend/generated/l10n.dart';
import 'package:kutu_frontend/shared/widgets/app_bar.dart';

class BrandDetailView extends StatelessWidget {
  final Brand brand;
  final int brandId;

  const BrandDetailView({
    super.key,
    required this.brand,
    required this.brandId,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: colors.surface,
      appBar: LayerAppBar(title: brand.brandName),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              brand.brandName,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: colors.onSurface,
                height: 1.5,
              ),
            ),

            const SizedBox(height: 15),

            Row(
              children: [
                Icon(Icons.public, size: 16, color: colors.outline),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    brand.country,
                    style: TextStyle(fontSize: 14, color: colors.outline),
                  ),
                ),
              ],
            ),

            if (brand.address != null && brand.address!.isNotEmpty) ...[
              const SizedBox(height: 6),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.location_on_outlined,
                    size: 16,
                    color: colors.outline,
                  ),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      brand.address!,
                      style: TextStyle(fontSize: 14, color: colors.outline),
                    ),
                  ),
                ],
              ),
            ],

            const SizedBox(height: 30),

            Text(
              brand.description ?? S.of(context).noBrandDescription,
              style: TextStyle(
                fontSize: 16,
                color: colors.onSurface,
                height: 1.5,
              ),
            ),

            const SizedBox(height: 40),

            BrandProductsSection(brandId: brandId),

            const SizedBox(height: 60),
          ],
        ),
      ),
    );
  }
}
