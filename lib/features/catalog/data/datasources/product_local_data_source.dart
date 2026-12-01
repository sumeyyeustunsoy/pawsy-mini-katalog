import 'dart:convert';

import 'package:flutter/services.dart';

import '../models/product_model.dart';

class ProductLocalDataSource {
  Future<List<ProductModel>> getProducts() async {
    final rawJson = await rootBundle.loadString('assets/data/products.json');
    final decoded = jsonDecode(rawJson) as List<dynamic>;
    return decoded
        .map((item) => ProductModel.fromJson(item as Map<String, dynamic>))
        .toList();
  }
}
