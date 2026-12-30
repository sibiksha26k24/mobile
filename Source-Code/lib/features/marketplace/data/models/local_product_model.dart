import '../../domain/entities/local_product.dart';

/// Data model with JSON helpers for [LocalProduct].
class LocalProductModel extends LocalProduct {
  const LocalProductModel({
    required super.id,
    required super.name,
    required super.sellerName,
    required super.ward,
    required super.category,
    required super.price,
    required super.unit,
    required super.stockCount,
    required super.rating,
    required super.description,
    super.isOrganic,
  });

  factory LocalProductModel.fromJson(Map<String, dynamic> json) {
    return LocalProductModel(
      id: json['id'] as String,
      name: json['name'] as String,
      sellerName: json['sellerName'] as String,
      ward: json['ward'] as String,
      category: ProductCategory.values.byName(json['category'] as String),
      price: (json['price'] as num).toDouble(),
      unit: json['unit'] as String,
      stockCount: json['stockCount'] as int,
      rating: (json['rating'] as num).toDouble(),
      description: json['description'] as String,
      isOrganic: json['isOrganic'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'sellerName': sellerName,
        'ward': ward,
        'category': category.name,
        'price': price,
        'unit': unit,
        'stockCount': stockCount,
        'rating': rating,
        'description': description,
        'isOrganic': isOrganic,
      };
}
