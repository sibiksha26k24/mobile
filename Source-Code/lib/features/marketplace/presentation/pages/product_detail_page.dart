import 'package:flutter/material.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/utils/responsive.dart';
import '../../../../core/widgets/status_badge.dart';
import '../../domain/entities/local_product.dart';
import '../controllers/marketplace_controller.dart';

/// Detail view for inspecting a local village product and reserving quantity.
class ProductDetailPage extends StatelessWidget {
  const ProductDetailPage({
    super.key,
    required this.product,
    required this.controller,
  });

  final LocalProduct product;
  final MarketplaceController controller;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(product.name)),
      body: ListenableBuilder(
        listenable: controller,
        builder: (context, _) {
          final qty = controller.quantityFor(product.id);
          return SingleChildScrollView(
            padding: EdgeInsets.all(Responsive.horizontalPadding(context)),
            child: CenteredContent(
              maxWidth: 760,
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(AppConstants.spaceLg),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Wrap(
                        spacing: AppConstants.spaceSm,
                        runSpacing: AppConstants.spaceSm,
                        children: [
                          StatusBadge(
                            label: product.category.label,
                            color: theme.colorScheme.primary,
                          ),
                          if (product.isOrganic)
                            const StatusBadge(
                              label: 'Organic',
                              color: AppColors.success,
                              icon: Icons.eco_rounded,
                            ),
                          StatusBadge(
                            label: product.inStock ? 'In Stock' : 'Out of Stock',
                            color: product.inStock
                                ? AppColors.success
                                : AppColors.danger,
                          ),
                        ],
                      ),
                      const SizedBox(height: AppConstants.spaceMd),
                      Text(
                        product.name,
                        style: theme.textTheme.headlineSmall,
                      ),
                      const SizedBox(height: AppConstants.spaceSm),
                      Text(
                        '${Formatters.currencyInr(product.price)} / ${product.unit}',
                        style: theme.textTheme.headlineMedium?.copyWith(
                          color: theme.colorScheme.primary,
                        ),
                      ),
                      const SizedBox(height: AppConstants.spaceMd),
                      Text(
                        product.description,
                        style: theme.textTheme.bodyLarge,
                      ),
                      const Divider(height: AppConstants.spaceXl),
                      _InfoRow(
                        icon: Icons.store_rounded,
                        label: 'Seller',
                        value: '${product.sellerName} (${product.ward})',
                      ),
                      const SizedBox(height: AppConstants.spaceSm),
                      _InfoRow(
                        icon: Icons.inventory_2_outlined,
                        label: 'Availability',
                        value: '${product.stockCount} ${product.unit} available',
                      ),
                      const SizedBox(height: AppConstants.spaceSm),
                      _InfoRow(
                        icon: Icons.star_rounded,
                        label: 'Community Rating',
                        value: '${product.rating.toStringAsFixed(1)} / 5.0',
                      ),
                      const SizedBox(height: AppConstants.spaceLg),
                      if (qty > 0)
                        Row(
                          children: [
                            IconButton.outlined(
                              onPressed: () => controller.removeFromBasket(product.id),
                              icon: const Icon(Icons.remove),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: AppConstants.spaceMd,
                              ),
                              child: Text(
                                '$qty in inquiry bag',
                                style: theme.textTheme.titleMedium,
                              ),
                            ),
                            IconButton.filled(
                              onPressed: () => controller.addToBasket(product),
                              icon: const Icon(Icons.add),
                            ),
                          ],
                        )
                      else
                        SizedBox(
                          width: double.infinity,
                          child: FilledButton.icon(
                            onPressed: product.inStock
                                ? () {
                                    controller.addToBasket(product);
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(
                                          'Added ${product.name} to inquiry bag.',
                                        ),
                                      ),
                                    );
                                  }
                                : null,
                            icon: const Icon(Icons.shopping_bag_outlined),
                            label: Text(
                              product.inStock
                                  ? 'Add to Inquiry Bag'
                                  : 'Currently Unavailable',
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      children: [
        Icon(icon, size: 18, color: theme.colorScheme.onSurfaceVariant),
        const SizedBox(width: AppConstants.spaceSm),
        Text(
          '$label: ',
          style: theme.textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        Expanded(child: Text(value, style: theme.textTheme.bodyMedium)),
      ],
    );
  }
}
