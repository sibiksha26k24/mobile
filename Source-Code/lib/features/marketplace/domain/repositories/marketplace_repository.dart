import '../entities/local_product.dart';

/// Repository contract for local marketplace listings.
abstract interface class MarketplaceRepository {
  Future<List<LocalProduct>> getProducts();
}
