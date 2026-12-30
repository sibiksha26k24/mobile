import 'package:flutter/foundation.dart';

import '../../domain/entities/village_service.dart';
import '../../domain/usecases/get_village_services.dart';

/// State controller for the Village Services directory.
class ServicesController extends ChangeNotifier {
  ServicesController({required GetVillageServices getVillageServices})
      : _getVillageServices = getVillageServices;

  final GetVillageServices _getVillageServices;

  List<VillageService> _services = const [];
  ServiceCategory? _selectedCategory;
  String _searchQuery = '';
  bool _isLoading = false;
  String? _errorMessage;

  List<VillageService> get services => _services;
  ServiceCategory? get selectedCategory => _selectedCategory;
  String get searchQuery => _searchQuery;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> load() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _services = await _getVillageServices(
        category: _selectedCategory,
        query: _searchQuery,
      );
    } catch (_) {
      _errorMessage = 'Could not load village services.';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> selectCategory(ServiceCategory? category) async {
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
}
