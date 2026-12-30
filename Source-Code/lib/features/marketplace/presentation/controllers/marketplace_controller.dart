import 'package:flutter/foundation.dart';

import '../../domain/entities/local_product.dart';
import '../../domain/usecases/get_local_products.dart';

/// State controller for the Local Marketplace feature.
class MarketplaceController extends ChangeNotifier {
  MarketplaceController({required GetLocalProducts getLocalProducts})
      : _getLocalProducts = getLocalProducts;

  final GetLocalProducts _getLocalProducts;

  List<LocalProduct> _products = const [];
  final Map<String, int> _basket = {};
  ProductCategory? _selectedCategory;
  String _searchQuery = '';
  bool _isLoading = false;
  String? _errorMessage;

  List<LocalProduct> get products => _products;
  ProductCategory? get selectedCategory => _selectedCategory;
  String get searchQuery => _searchQuery;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  int get basketItemCount =>
      _basket.values.fold(0, (sum, quantity) => sum + quantity);

  Map<String, int> get basketEntries => Map.unmodifiable(_basket);

  int quantityFor(String productId) => _basket[productId] ?? 0;

  double get basketTotal {
    var total = 0.0;
    for (final entry in _basket.entries) {
      final matches = _products.where((p) => p.id == entry.key);
      if (matches.isNotEmpty) {
        total += matches.first.price * entry.value;
      }
    }
    return total;
  }

  Future<void> load() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _products = await _getLocalProducts(
        category: _selectedCategory,
        query: _searchQuery,
      );
    } catch (_) {
      _errorMessage = 'Could not load marketplace items.';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> selectCategory(ProductCategory? category) async {
    _selectedCategory = category;
    await load();
  }

  Future<void> updateSearch(String query) async {
    _searchQuery = query;
    await load();
  }

  Future<void> clearFilters() async {
    _selectedCategory = null;
    _searchQuery = '';
    await load();
  }

  void addToBasket(LocalProduct product) {
    if (!product.inStock) return;
    _basket.update(product.id, (count) => count + 1, ifAbsent: () => 1);
    notifyListeners();
  }

  void removeFromBasket(String productId) {
    final current = _basket[productId] ?? 0;
    if (current <= 1) {
      _basket.remove(productId);
    } else {
      _basket[productId] = current - 1;
    }
    notifyListeners();
  }

  void clearBasket() {
    _basket.clear();
    notifyListeners();
  }
}
