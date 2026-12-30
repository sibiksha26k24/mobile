/// Directory categories for essential village services.
enum ServiceCategory {
  health('Health'),
  agriculture('Agriculture'),
  education('Education'),
  utilities('Utilities'),
  transport('Transport'),
  panchayat('Panchayat');

  const ServiceCategory(this.label);
  final String label;
}

/// Domain entity representing a local public or community service.
class VillageService {
  const VillageService({
    required this.id,
    required this.name,
    required this.category,
    required this.contactName,
    required this.phoneNumber,
    required this.location,
    required this.hours,
    required this.description,
    this.isEmergency = false,
  });

  final String id;
  final String name;
  final ServiceCategory category;
  final String contactName;
  final String phoneNumber;
  final String location;
  final String hours;
  final String description;
  final bool isEmergency;
}
