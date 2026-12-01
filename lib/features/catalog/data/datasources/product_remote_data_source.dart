import 'dart:convert';
import 'dart:io';

import '../models/product_model.dart';

class ProductRemoteDataSource {
  static final Uri _productsUri = Uri.parse('https://wantapi.com/products.php');

  Future<List<ProductModel>> getProducts() async {
    final client = HttpClient()..connectionTimeout = const Duration(seconds: 4);
    try {
      final request = await client
          .getUrl(_productsUri)
          .timeout(const Duration(seconds: 5));
      request.headers.set(HttpHeaders.acceptHeader, 'application/json');
      final response = await request.close().timeout(
        const Duration(seconds: 5),
      );
      if (response.statusCode < 200 || response.statusCode >= 300) {
        throw HttpException(
          'Ürün servisi yanıt vermedi: ${response.statusCode}',
        );
      }

      final body = await response.transform(utf8.decoder).join();
      final decoded = jsonDecode(body);
      final List<dynamic> items;
      if (decoded is List<dynamic>) {
        items = decoded;
      } else if (decoded is Map<String, dynamic> &&
          decoded['products'] is List) {
        items = decoded['products'] as List<dynamic>;
      } else if (decoded is Map<String, dynamic> && decoded['data'] is List) {
        items = decoded['data'] as List<dynamic>;
      } else {
        throw const FormatException('Ürün verisinin biçimi tanınamadı.');
      }

      return items
          .whereType<Map<String, dynamic>>()
          .map(ProductModel.fromJson)
          .toList();
    } finally {
      client.close(force: true);
    }
  }
}
