import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../../domain/entities/customer_profile.dart';
import '../../domain/entities/pawsy_order.dart';

class AccountLocalDataSource {
  static const _profileKey = 'pawsy.customer_profile';
  static const _ordersKey = 'pawsy.order_history';

  Future<CustomerProfile> loadProfile() async {
    final preferences = await SharedPreferences.getInstance();
    final encoded = preferences.getString(_profileKey);
    if (encoded == null) return const CustomerProfile();
    try {
      final decoded = jsonDecode(encoded);
      if (decoded is Map<String, dynamic>) {
        return CustomerProfile.fromJson(decoded);
      }
    } on FormatException {
      // Ignore malformed local data and start with an empty profile.
    }
    return const CustomerProfile();
  }

  Future<void> saveProfile(CustomerProfile profile) async {
    final preferences = await SharedPreferences.getInstance();
    await preferences.setString(_profileKey, jsonEncode(profile.toJson()));
  }

  Future<List<PawsyOrder>> loadOrders() async {
    final preferences = await SharedPreferences.getInstance();
    final encoded = preferences.getString(_ordersKey);
    if (encoded == null) return [];
    try {
      final decoded = jsonDecode(encoded);
      if (decoded is! List) return [];
      return decoded
          .whereType<Map<String, dynamic>>()
          .map(PawsyOrder.fromJson)
          .toList(growable: false);
    } on FormatException {
      return [];
    }
  }

  Future<void> saveOrders(List<PawsyOrder> orders) async {
    final preferences = await SharedPreferences.getInstance();
    await preferences.setString(
      _ordersKey,
      jsonEncode(orders.map((order) => order.toJson()).toList()),
    );
  }
}
