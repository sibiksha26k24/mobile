import '../entities/village_service.dart';
import '../repositories/service_repository.dart';

/// Use case that fetches and optionally filters village services.
class GetVillageServices {
  const GetVillageServices(this._repository);

  final ServiceRepository _repository;

  Future<List<VillageService>> call({
    ServiceCategory? category,
    String query = '',
  }) async {
    final services = await _repository.getServices();
    final trimmed = query.trim().toLowerCase();

    final filtered = services.where((service) {
      final matchesCategory = category == null || service.category == category;
      if (!matchesCategory) return false;
      if (trimmed.isEmpty) return true;
      return service.name.toLowerCase().contains(trimmed) ||
          service.contactName.toLowerCase().contains(trimmed) ||
          service.location.toLowerCase().contains(trimmed) ||
          service.category.label.toLowerCase().contains(trimmed);
    }).toList()
      ..sort((a, b) {
        if (a.isEmergency != b.isEmergency) {
          return a.isEmergency ? -1 : 1;
        }
        return a.name.compareTo(b.name);
      });

    return filtered;
  }
}
