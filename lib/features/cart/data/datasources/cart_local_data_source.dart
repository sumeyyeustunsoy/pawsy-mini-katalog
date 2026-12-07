import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

class CartLocalDataSource {
  static const _key = 'pawsy.cart_items';

  Future<List<Map<String, dynamic>>> loadItems() async {
    final preferences = await SharedPreferences.getInstance();
    final encoded = preferences.getString(_key);
    if (encoded == null || encoded.isEmpty) return [];

    try {
      final decoded = jsonDecode(encoded);
      if (decoded is! List) return [];
      return decoded.whereType<Map<String, dynamic>>().toList(growable: false);
    } on FormatException {
      return [];
    }
  }

  Future<void> saveItems(List<Map<String, dynamic>> items) async {
    final preferences = await SharedPreferences.getInstance();
    await preferences.setString(_key, jsonEncode(items));
  }
}
