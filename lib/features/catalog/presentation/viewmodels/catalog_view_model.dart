import 'package:flutter/foundation.dart';

import '../../domain/entities/product.dart';
import '../../domain/usecases/get_products.dart';

class CatalogViewModel extends ChangeNotifier {
  CatalogViewModel(this._getProducts) {
    loadProducts();
  }

  final GetProducts _getProducts;
  List<Product> _products = [];
  final Set<int> _favoriteIds = {};
  bool _isLoading = true;
  String? _errorMessage;
  String _query = '';
  String _selectedCategory = 'Tümü';

  List<Product> get products => List.unmodifiable(_products);
  List<Product> get favorites =>
      _products.where((product) => _favoriteIds.contains(product.id)).toList();
  bool isFavorite(int productId) => _favoriteIds.contains(productId);

  void toggleFavorite(Product product) {
    if (!_favoriteIds.add(product.id)) _favoriteIds.remove(product.id);
    notifyListeners();
  }
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  String get selectedCategory => _selectedCategory;
  String get query => _query;

  List<String> get categories => [
    'Tümü',
    ...{for (final product in _products) product.category},
  ];

  List<Product> get visibleProducts {
    final normalizedQuery = _query.trim().toLowerCase();
    return _products.where((product) {
      final matchesCategory =
          _selectedCategory == 'Tümü' || product.category == _selectedCategory;
      final matchesQuery =
          normalizedQuery.isEmpty ||
          product.name.toLowerCase().contains(normalizedQuery) ||
          product.category.toLowerCase().contains(normalizedQuery);
      return matchesCategory && matchesQuery;
    }).toList();
  }

  List<Product> get featuredProducts =>
      _products.where((product) => product.isFeatured).toList();

  Future<void> loadProducts() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();
    try {
      _products = await _getProducts();
      if (_products.isEmpty) _errorMessage = 'Şimdilik gösterilecek ürün yok.';
    } catch (_) {
      _errorMessage = 'Ürünler yüklenemedi. Yeniden deneyebilirsin.';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void search(String value) {
    _query = value;
    notifyListeners();
  }

  void selectCategory(String value) {
    _selectedCategory = value;
    notifyListeners();
  }
}
