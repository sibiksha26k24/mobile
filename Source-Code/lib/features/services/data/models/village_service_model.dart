import '../../domain/entities/village_service.dart';

/// Data model with JSON helpers for [VillageService].
class VillageServiceModel extends VillageService {
  const VillageServiceModel({
    required super.id,
    required super.name,
    required super.category,
    required super.contactName,
    required super.phoneNumber,
    required super.location,
    required super.hours,
    required super.description,
    super.isEmergency,
  });

  factory VillageServiceModel.fromJson(Map<String, dynamic> json) {
    return VillageServiceModel(
      id: json['id'] as String,
      name: json['name'] as String,
      category: ServiceCategory.values.byName(json['category'] as String),
      contactName: json['contactName'] as String,
      phoneNumber: json['phoneNumber'] as String,
      location: json['location'] as String,
      hours: json['hours'] as String,
      description: json['description'] as String,
      isEmergency: json['isEmergency'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'category': category.name,
        'contactName': contactName,
        'phoneNumber': phoneNumber,
        'location': location,
        'hours': hours,
        'description': description,
        'isEmergency': isEmergency,
      };
}
