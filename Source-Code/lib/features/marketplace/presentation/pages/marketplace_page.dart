import 'package:flutter/material.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/utils/responsive.dart';
import '../../../../core/widgets/empty_state_view.dart';
import '../../../../core/widgets/error_state_view.dart';
import '../../../../core/widgets/section_header.dart';
import '../controllers/marketplace_controller.dart';
import '../widgets/category_filter_bar.dart';
import '../widgets/product_card.dart';
import 'product_detail_page.dart';

/// Local marketplace page supporting search, category filtering, and inquiry bag.
class MarketplacePage extends StatelessWidget {
  const MarketplacePage({
    super.key,
    required this.controller,
  });

  final MarketplaceController controller;

  @override
  Widget build(BuildContext context) {
    final padding = Responsive.horizontalPadding(context);

    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        return SingleChildScrollView(
          padding: EdgeInsets.all(padding),
          child: CenteredContent(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SectionHeader(
                  title: 'Local Marketplace',
                  subtitle: 'Buy direct from village farmers, dairies, and artisans',
                  icon: Icons.storefront_rounded,
                  actionLabel: controller.basketItemCount > 0
                      ? 'Bag (${controller.basketItemCount})'
                      : null,
                  onAction: controller.basketItemCount > 0
                      ? () => _showBasketSheet(context)
                      : null,
                ),
                const SizedBox(height: AppConstants.spaceMd),
                TextField(
                  onChanged: controller.updateSearch,
                  decoration: const InputDecoration(
                    hintText: 'Search produce, dairy, sellers...',
                    prefixIcon: Icon(Icons.search_rounded),
                  ),
                ),
                const SizedBox(height: AppConstants.spaceMd),
                CategoryFilterBar(
                  selectedCategory: controller.selectedCategory,
                  onSelected: controller.selectCategory,
                ),
                const SizedBox(height: AppConstants.spaceMd),
                if (controller.isLoading && controller.products.isEmpty)
                  const Padding(
                    padding: EdgeInsets.all(AppConstants.spaceXl),
                    child: Center(child: CircularProgressIndicator()),
                  )
                else if (controller.errorMessage != null)
                  ErrorStateView(
                    message: controller.errorMessage!,
                    onRetry: controller.load,
                  )
                else if (controller.products.isEmpty)
                  EmptyStateView(
                    icon: Icons.storefront_outlined,
                    title: 'No matching listings',
                    message: 'Try clearing your search or selecting another category.',
                    actionLabel: 'Reset Filters',
                    onAction: controller.clearFilters,
                  )
                else
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: controller.products.length,
                    gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                      maxCrossAxisExtent: 340,
                      mainAxisExtent: 296,
                      crossAxisSpacing: AppConstants.spaceMd,
                      mainAxisSpacing: AppConstants.spaceMd,
                    ),
                    itemBuilder: (context, index) {
                      final product = controller.products[index];
                      return ProductCard(
                        product: product,
                        quantityInBasket: controller.quantityFor(product.id),
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (_) => ProductDetailPage(
                                product: product,
                                controller: controller,
                              ),
                            ),
                          );
                        },
                        onAdd: () {
                          controller.addToBasket(product);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                '${product.name} added to inquiry bag.',
                              ),
                              duration: const Duration(seconds: 2),
                            ),
                          );
                        },
                      );
                    },
                  ),
                const SizedBox(height: AppConstants.spaceXl),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showBasketSheet(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (context) => ListenableBuilder(
        listenable: controller,
        builder: (context, _) {
          final entries = controller.basketEntries.entries.toList();
          return Padding(
            padding: const EdgeInsets.all(AppConstants.spaceLg),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Inquiry Bag (${controller.basketItemCount})',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: AppConstants.spaceMd),
                for (final entry in entries)
                  _BasketLine(
                    controller: controller,
                    productId: entry.key,
                    quantity: entry.value,
                  ),
                const Divider(height: AppConstants.spaceLg),
                Row(
                  children: [
                    Text(
                      'Estimated Total',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const Spacer(),
                    Text(
                      Formatters.currencyInr(controller.basketTotal),
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            color: Theme.of(context).colorScheme.primary,
                          ),
                    ),
                  ],
                ),
                const SizedBox(height: AppConstants.spaceMd),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: () {
                      controller.clearBasket();
                      Navigator.of(context).pop();
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            'Inquiry saved! Contact sellers at the market yard.',
                          ),
                        ),
                      );
                    },
                    icon: const Icon(Icons.check_circle_outline_rounded),
                    label: const Text('Confirm Pickup Inquiry'),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _BasketLine extends StatelessWidget {
  const _BasketLine({
    required this.controller,
    required this.productId,
    required this.quantity,
  });

  final MarketplaceController controller;
  final String productId;
  final int quantity;

  @override
  Widget build(BuildContext context) {
    final matches = controller.products.where((p) => p.id == productId);
    if (matches.isEmpty) return const SizedBox.shrink();
    final product = matches.first;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(product.name, style: Theme.of(context).textTheme.bodyLarge),
                Text(
                  '${Formatters.currencyInr(product.price)} × $quantity',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: () => controller.removeFromBasket(product.id),
            icon: const Icon(Icons.remove_circle_outline),
          ),
          IconButton(
            onPressed: () => controller.addToBasket(product),
            icon: const Icon(Icons.add_circle_outline),
          ),
        ],
      ),
    );
  }
}
