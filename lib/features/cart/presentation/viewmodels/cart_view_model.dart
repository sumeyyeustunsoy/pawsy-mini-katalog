import 'package:flutter/foundation.dart';

import '../../../catalog/domain/entities/product.dart';

class CartLine {
  const CartLine({required this.product, required this.quantity});

  final Product product;
  final int quantity;
}

class CartViewModel extends ChangeNotifier {
  final Map<int, CartLine> _items = {};

  List<CartLine> get items => List.unmodifiable(_items.values);
  int get itemCount =>
      _items.values.fold(0, (sum, line) => sum + line.quantity);
  double get total => _items.values.fold(
    0,
    (sum, line) => sum + line.product.price * line.quantity,
  );

  int quantityFor(int productId) => _items[productId]?.quantity ?? 0;

  void add(Product product) {
    final current = _items[product.id];
    _items[product.id] = CartLine(
      product: product,
      quantity: (current?.quantity ?? 0) + 1,
    );
    notifyListeners();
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
  }

  void remove(Product product) {
    _items.remove(product.id);
    notifyListeners();
  }

  void clear() {
    if (_items.isEmpty) return;
    _items.clear();
    notifyListeners();
  }
}
