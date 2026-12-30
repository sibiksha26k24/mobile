import '../entities/village_service.dart';

/// Repository contract for the village service directory.
abstract interface class ServiceRepository {
  Future<List<VillageService>> getServices();
}
