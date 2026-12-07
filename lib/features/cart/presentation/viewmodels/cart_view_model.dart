import 'package:flutter/foundation.dart';

import '../../data/datasources/cart_local_data_source.dart';
import '../../../catalog/domain/entities/product.dart';

class CartLine {
  const CartLine({required this.product, required this.quantity});

  final Product product;
  final int quantity;
  double get subtotal => product.price * quantity;
}

class CartViewModel extends ChangeNotifier {
  CartViewModel({CartLocalDataSource? localDataSource})
    : _localDataSource = localDataSource ?? CartLocalDataSource() {
    _restoreItems();
  }

  final CartLocalDataSource _localDataSource;
  final Map<int, CartLine> _items = {};

  List<CartLine> get items => List.unmodifiable(_items.values);
  int get itemCount =>
      _items.values.fold(0, (sum, line) => sum + line.quantity);
  double get total => _items.values.fold(0, (sum, line) => sum + line.subtotal);

  int quantityFor(int productId) => _items[productId]?.quantity ?? 0;

  void add(Product product) {
    final current = _items[product.id];
    _items[product.id] = CartLine(
      product: product,
      quantity: (current?.quantity ?? 0) + 1,
    );
    notifyListeners();
    _persistItems();
  }

  void decrease(Product product) {
    final current = _items[product.id];
    if (current == null) return;
    if (current.quantity <= 1) {
      _items.remove(product.id);
    } else {
      _items[product.id] = CartLine(
        product: product,
        quantity: current.quantity - 1,
      );
    }
    notifyListeners();
    _persistItems();
  }

  void remove(Product product) {
    _items.remove(product.id);
    notifyListeners();
    _persistItems();
  }

  void clear() {
    if (_items.isEmpty) return;
    _items.clear();
    notifyListeners();
    _persistItems();
  }

  Future<void> _restoreItems() async {
    try {
      final savedItems = await _localDataSource.loadItems();
      for (final saved in savedItems) {
        final rawProduct = saved['product'];
        final rawQuantity = saved['quantity'];
        if (rawProduct is! Map<String, dynamic> ||
            rawQuantity is! num ||
            rawQuantity <= 0) {
          continue;
        }
        final product = Product.fromJson(rawProduct);
        _items.putIfAbsent(
          product.id,
          () => CartLine(product: product, quantity: rawQuantity.toInt()),
        );
      }
      notifyListeners();
    } catch (_) {
      // The cart remains usable if local storage is unavailable.
    }
  }

  void _persistItems() {
    final snapshot = _items.values
        .map(
          (line) => {
            'product': line.product.toJson(),
            'quantity': line.quantity,
          },
        )
        .toList(growable: false);
    _localDataSource.saveItems(snapshot).ignore();
  }
}
