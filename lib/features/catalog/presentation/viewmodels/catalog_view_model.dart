import 'package:flutter/foundation.dart';

import '../../data/datasources/favorite_local_data_source.dart';
import '../../domain/entities/product.dart';
import '../../domain/usecases/get_products.dart';

enum CatalogSortOrder { recommended, priceLowToHigh, priceHighToLow }

class CatalogViewModel extends ChangeNotifier {
  CatalogViewModel(
    this._getProducts, {
    FavoriteLocalDataSource? favoriteDataSource,
  }) : _favoriteDataSource = favoriteDataSource ?? FavoriteLocalDataSource() {
    _initialize();
  }

  final GetProducts _getProducts;
  final FavoriteLocalDataSource _favoriteDataSource;
  List<Product> _products = [];
  final Set<int> _favoriteIds = {};
  final Map<int, Product> _favoriteProducts = {};
  Future<void> _favoriteWrites = Future<void>.value();
  bool _isLoading = true;
  String? _errorMessage;
  String _query = '';
  String _selectedCategory = 'Tümü';
  CatalogSortOrder _sortOrder = CatalogSortOrder.recommended;

  Future<void> _initialize() async {
    await _restoreFavorites();
    await loadProducts();
  }

  List<Product> get products => List.unmodifiable(_products);
  List<Product> get favorites {
    final currentProducts = {
      for (final product in _products) product.id: product,
    };
    return [
      for (final id in _favoriteIds)
        _favoriteProducts[id] ?? currentProducts[id],
    ].whereType<Product>().toList();
  }

  bool isFavorite(int productId) => _favoriteIds.contains(productId);
  CatalogSortOrder get sortOrder => _sortOrder;

  Future<void> toggleFavorite(Product product) async {
    if (_favoriteIds.contains(product.id)) {
      _favoriteIds.remove(product.id);
      _favoriteProducts.remove(product.id);
    } else {
      _favoriteIds.add(product.id);
      _favoriteProducts[product.id] = product;
    }
    notifyListeners();
    await _persistFavorites();
  }

  Future<void> _restoreFavorites() async {
    try {
      _favoriteProducts.addAll(
        await _favoriteDataSource.loadFavoriteProducts(),
      );
      _favoriteIds.addAll(_favoriteProducts.keys);
      _favoriteIds.addAll(await _favoriteDataSource.loadLegacyFavoriteIds());
      _attachAvailableProductsToLegacyFavorites();
      notifyListeners();
      await _persistFavorites();
    } catch (_) {
      // The catalog remains usable if local storage is unavailable.
    }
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
    final filtered = _products.where((product) {
      final matchesCategory =
          _selectedCategory == 'Tümü' || product.category == _selectedCategory;
      final matchesQuery =
          normalizedQuery.isEmpty ||
          product.name.toLowerCase().contains(normalizedQuery) ||
          product.category.toLowerCase().contains(normalizedQuery);
      return matchesCategory && matchesQuery;
    }).toList();
    switch (_sortOrder) {
      case CatalogSortOrder.priceLowToHigh:
        filtered.sort((a, b) => a.price.compareTo(b.price));
        break;
      case CatalogSortOrder.priceHighToLow:
        filtered.sort((a, b) => b.price.compareTo(a.price));
        break;
      case CatalogSortOrder.recommended:
        break;
    }
    return filtered;
  }

  List<Product> get featuredProducts =>
      _products.where((product) => product.isFeatured).toList();

  Future<void> loadProducts() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();
    try {
      _products = await _getProducts();
      _attachAvailableProductsToLegacyFavorites();
      await _persistFavorites();
      if (_products.isEmpty) _errorMessage = 'Şimdilik gösterilecek ürün yok.';
    } catch (_) {
      _errorMessage = 'Ürünler yüklenemedi. Yeniden deneyebilirsin.';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void _attachAvailableProductsToLegacyFavorites() {
    for (final product in _products) {
      if (_favoriteIds.contains(product.id)) {
        _favoriteProducts.putIfAbsent(product.id, () => product);
      }
    }
  }

  Future<void> _persistFavorites() async {
    // Serialize writes so a slower earlier platform write cannot overwrite a
    // more recent favorite change.
    final productsSnapshot = List<Product>.of(_favoriteProducts.values);
    final idsSnapshot = Set<int>.of(_favoriteIds);
    try {
      _favoriteWrites = _favoriteWrites.then(
        (_) => _favoriteDataSource.saveFavoriteProducts(
          productsSnapshot,
          idsSnapshot,
        ),
      );
      await _favoriteWrites;
    } catch (_) {
      // The catalog stays usable if writing local preferences fails.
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

  void setSortOrder(CatalogSortOrder value) {
    if (_sortOrder == value) return;
    _sortOrder = value;
    notifyListeners();
  }
}
