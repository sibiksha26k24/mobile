/// Marketplace product categories available in VillageZone.
enum ProductCategory {
  produce('Produce'),
  dairy('Dairy'),
  grains('Grains'),
  handloom('Handloom'),
  tools('Tools');

  const ProductCategory(this.label);
  final String label;
}

/// Domain entity representing a local village marketplace item.
class LocalProduct {
  const LocalProduct({
    required this.id,
    required this.name,
    required this.sellerName,
    required this.ward,
    required this.category,
    required this.price,
    required this.unit,
    required this.stockCount,
    required this.rating,
    required this.description,
    this.isOrganic = false,
  });

  final String id;
  final String name;
  final String sellerName;
  final String ward;
  final ProductCategory category;
  final double price;
  final String unit;
  final int stockCount;
  final double rating;
  final String description;
  final bool isOrganic;

  bool get inStock => stockCount > 0;
}
