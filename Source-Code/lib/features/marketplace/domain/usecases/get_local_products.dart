import '../entities/local_product.dart';
import '../repositories/marketplace_repository.dart';

/// Use case to fetch and optionally filter local marketplace products.
class GetLocalProducts {
  const GetLocalProducts(this._repository);

  final MarketplaceRepository _repository;

  Future<List<LocalProduct>> call({
    ProductCategory? category,
    String query = '',
  }) async {
    final products = await _repository.getProducts();
    final trimmed = query.trim().toLowerCase();

    return products.where((product) {
      final matchesCategory = category == null || product.category == category;
      if (!matchesCategory) return false;
      if (trimmed.isEmpty) return true;
      return product.name.toLowerCase().contains(trimmed) ||
          product.sellerName.toLowerCase().contains(trimmed) ||
          product.description.toLowerCase().contains(trimmed) ||
          product.category.label.toLowerCase().contains(trimmed);
    }).toList();
  }
}
