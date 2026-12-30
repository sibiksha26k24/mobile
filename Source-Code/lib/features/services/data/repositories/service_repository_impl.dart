import '../../domain/entities/village_service.dart';
import '../../domain/repositories/service_repository.dart';
import '../datasources/service_local_datasource.dart';

/// Concrete [ServiceRepository] backed by [ServiceLocalDataSource].
class ServiceRepositoryImpl implements ServiceRepository {
  const ServiceRepositoryImpl(this._localDataSource);

  final ServiceLocalDataSource _localDataSource;

  @override
  Future<List<VillageService>> getServices() {
    return _localDataSource.fetchServices();
  }
}
