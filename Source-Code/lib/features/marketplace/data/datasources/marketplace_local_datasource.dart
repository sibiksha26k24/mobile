import '../../domain/entities/local_product.dart';
import '../models/local_product_model.dart';

/// Local seed datasource for VillageZone marketplace listings.
class MarketplaceLocalDataSource {
  Future<List<LocalProductModel>> fetchProducts() async {
    return const [
      LocalProductModel(
        id: 'prod-1',
        name: 'Fresh Red Tomatoes',
        sellerName: 'Lakshmi Farms',
        ward: 'Ward 2',
        category: ProductCategory.produce,
        price: 40,
        unit: 'kg',
        stockCount: 38,
        rating: 4.8,
        description:
            'Vine-ripened tomatoes harvested early this morning without synthetic pesticides. Ideal for cooking and preserving.',
        isOrganic: true,
      ),
      LocalProductModel(
        id: 'prod-2',
        name: 'A2 Desi Cow Milk',
        sellerName: 'Ramesh Dairy',
        ward: 'Ward 1',
        category: ProductCategory.dairy,
        price: 65,
        unit: 'litre',
        stockCount: 22,
        rating: 4.9,
        description:
            'Fresh morning milk from grass-fed indigenous cows, delivered chilled in reusable glass bottles.',
        isOrganic: true,
      ),
      LocalProductModel(
        id: 'prod-3',
        name: 'Sona Masoori Rice',
        sellerName: 'Kaveri Growers Co-op',
        ward: 'Ward 4',
        category: ProductCategory.grains,
        price: 58,
        unit: 'kg',
        stockCount: 120,
        rating: 4.7,
        description:
            'Aged single-harvest paddy rice milled locally. Light, aromatic grain suited for everyday meals.',
      ),
      LocalProductModel(
        id: 'prod-4',
        name: 'Handwoven Cotton Towel Set',
        sellerName: 'Meera Weavers SHG',
        ward: 'Ward 5',
        category: ProductCategory.handloom,
        price: 320,
        unit: 'pack of 2',
        stockCount: 14,
        rating: 4.9,
        description:
            'Breathable pit-loom cotton towels crafted by the Ward 5 women’s self-help group using natural dyes.',
        isOrganic: true,
      ),
      LocalProductModel(
        id: 'prod-5',
        name: 'Farm-Fresh Honey',
        sellerName: 'Hillview Apiary',
        ward: 'Ward 6',
        category: ProductCategory.produce,
        price: 420,
        unit: '500g jar',
        stockCount: 9,
        rating: 4.8,
        description:
            'Raw, unfiltered wildflower honey collected sustainably from nearby orchard apiaries.',
        isOrganic: true,
      ),
      LocalProductModel(
        id: 'prod-6',
        name: 'Forged Garden Hoe',
        sellerName: 'Balaji Ironworks',
        ward: 'Ward 3',
        category: ProductCategory.tools,
        price: 480,
        unit: 'piece',
        stockCount: 6,
        rating: 4.6,
        description:
            'Heavy-duty carbon-steel weeding hoe fitted with a seasoned neem wood handle for long field life.',
      ),
      LocalProductModel(
        id: 'prod-7',
        name: 'Organic Finger Millet (Ragi)',
        sellerName: 'Green Acres Collective',
        ward: 'Ward 6',
        category: ProductCategory.grains,
        price: 72,
        unit: 'kg',
        stockCount: 45,
        rating: 4.7,
        description:
            'Sun-dried, stone-cleaned whole ragi harvested from rainfed plots. Rich in calcium and dietary fiber.',
        isOrganic: true,
      ),
      LocalProductModel(
        id: 'prod-8',
        name: 'Cultured Buffalo Ghee',
        sellerName: 'Shanti Homestead',
        ward: 'Ward 3',
        category: ProductCategory.dairy,
        price: 790,
        unit: '500ml jar',
        stockCount: 0,
        rating: 4.9,
        description:
            'Small-batch bilona ghee slow-simmered over wood fire. Next fresh batch available this Saturday.',
        isOrganic: true,
      ),
    ];
  }
}
