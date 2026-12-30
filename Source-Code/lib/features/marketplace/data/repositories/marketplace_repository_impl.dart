import '../../domain/entities/local_product.dart';
import '../../domain/repositories/marketplace_repository.dart';
import '../datasources/marketplace_local_datasource.dart';

/// Concrete [MarketplaceRepository] backed by [MarketplaceLocalDataSource].
class MarketplaceRepositoryImpl implements MarketplaceRepository {
  const MarketplaceRepositoryImpl(this._localDataSource);

  final MarketplaceLocalDataSource _localDataSource;

  @override
  Future<List<LocalProduct>> getProducts() {
    return _localDataSource.fetchProducts();
  }
}
