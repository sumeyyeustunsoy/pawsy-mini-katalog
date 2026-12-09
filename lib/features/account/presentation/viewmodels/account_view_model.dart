import 'package:flutter/foundation.dart';

import '../../data/datasources/account_local_data_source.dart';
import '../../domain/entities/customer_profile.dart';
import '../../domain/entities/pawsy_order.dart';

class AccountViewModel extends ChangeNotifier {
  AccountViewModel({AccountLocalDataSource? dataSource})
    : _dataSource = dataSource ?? AccountLocalDataSource() {
    _restore();
  }

  final AccountLocalDataSource _dataSource;
  CustomerProfile _profile = const CustomerProfile();
  List<PawsyOrder> _orders = [];

  CustomerProfile get profile => _profile;
  List<PawsyOrder> get orders => List.unmodifiable(_orders);

  Future<void> _restore() async {
    try {
      _profile = await _dataSource.loadProfile();
      _orders = await _dataSource.loadOrders();
      notifyListeners();
    } catch (_) {
      // Keep the account screens usable if local storage is unavailable.
    }
  }

  Future<void> saveAddress({
    required String name,
    required String phone,
    required String city,
    required String district,
    required String address,
  }) async {
    _profile = _profile.copyWith(
      name: name.trim(),
      phone: phone.trim(),
      city: city.trim(),
      district: district.trim(),
      address: address.trim(),
    );
    notifyListeners();
    await _dataSource.saveProfile(_profile);
  }

  Future<void> saveCard({
    required String holder,
    required String lastFour,
  }) async {
    _profile = _profile.copyWith(
      cardHolder: holder.trim(),
      cardLastFour: lastFour,
    );
    notifyListeners();
    await _dataSource.saveProfile(_profile);
  }

  Future<PawsyOrder> placeDemoOrder({
    required List<PawsyOrderItem> items,
    required double total,
  }) async {
    final order = PawsyOrder(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      createdAt: DateTime.now(),
      total: total,
      items: List.unmodifiable(items),
    );
    _orders = [order, ..._orders];
    notifyListeners();
    await _dataSource.saveOrders(_orders);
    return order;
  }

  Future<void> requestReturn(String orderId, String reason) async {
    _orders = _orders
        .map(
          (order) => order.id == orderId
              ? order.copyWith(returnReason: reason)
              : order,
        )
        .toList(growable: false);
    notifyListeners();
    await _dataSource.saveOrders(_orders);
  }
}
