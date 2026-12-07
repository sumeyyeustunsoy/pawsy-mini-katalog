import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../../domain/entities/product.dart';

class FavoriteLocalDataSource {
  static const _productsKey = 'pawsy.favorite_products';
  static const _legacyIdsKey = 'pawsy.favorite_ids';

  Future<Map<int, Product>> loadFavoriteProducts() async {
    final preferences = await SharedPreferences.getInstance();
    final encoded = preferences.getString(_productsKey);
    if (encoded == null || encoded.isEmpty) return {};

    try {
      final decoded = jsonDecode(encoded);
      if (decoded is! List) return {};
      final products = <int, Product>{};
      for (final item in decoded.whereType<Map<String, dynamic>>()) {
        final product = Product.fromJson(item);
        products[product.id] = product;
      }
      return products;
    } on FormatException {
      return {};
    } on TypeError {
      return {};
    }
  }

  Future<Set<int>> loadLegacyFavoriteIds() async {
    final preferences = await SharedPreferences.getInstance();
    return (preferences.getStringList(_legacyIdsKey) ?? const <String>[])
        .map(int.tryParse)
        .whereType<int>()
        .toSet();
  }

  Future<void> saveFavoriteProducts(
    Iterable<Product> products,
    Set<int> favoriteIds,
  ) async {
    final preferences = await SharedPreferences.getInstance();
    await preferences.setString(
      _productsKey,
      jsonEncode(products.map((product) => product.toJson()).toList()),
    );
    await preferences.setStringList(
      _legacyIdsKey,
      favoriteIds.map((id) => id.toString()).toList(),
    );
  }
}
