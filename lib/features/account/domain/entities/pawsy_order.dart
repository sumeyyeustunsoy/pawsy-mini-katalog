class PawsyOrderItem {
  const PawsyOrderItem({
    required this.name,
    required this.quantity,
    required this.unitPrice,
  });

  final String name;
  final int quantity;
  final double unitPrice;

  double get subtotal => quantity * unitPrice;

  factory PawsyOrderItem.fromJson(Map<String, dynamic> json) => PawsyOrderItem(
    name: json['name'] as String? ?? '',
    quantity: (json['quantity'] as num?)?.toInt() ?? 1,
    unitPrice: (json['unitPrice'] as num?)?.toDouble() ?? 0,
  );

  Map<String, dynamic> toJson() => {
    'name': name,
    'quantity': quantity,
    'unitPrice': unitPrice,
  };
}

class PawsyOrder {
  const PawsyOrder({
    required this.id,
    required this.createdAt,
    required this.total,
    required this.items,
    this.returnReason,
  });

  final String id;
  final DateTime createdAt;
  final double total;
  final List<PawsyOrderItem> items;
  final String? returnReason;

  bool get returnRequested => returnReason != null;

  PawsyOrder copyWith({String? returnReason}) => PawsyOrder(
    id: id,
    createdAt: createdAt,
    total: total,
    items: items,
    returnReason: returnReason ?? this.returnReason,
  );

  factory PawsyOrder.fromJson(Map<String, dynamic> json) => PawsyOrder(
    id: json['id'] as String? ?? '',
    createdAt:
        DateTime.tryParse(json['createdAt'] as String? ?? '') ??
        DateTime.fromMillisecondsSinceEpoch(0),
    total: (json['total'] as num?)?.toDouble() ?? 0,
    items: (json['items'] as List<dynamic>? ?? const [])
        .whereType<Map<String, dynamic>>()
        .map(PawsyOrderItem.fromJson)
        .toList(growable: false),
    returnReason: json['returnReason'] as String?,
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'createdAt': createdAt.toIso8601String(),
    'total': total,
    'items': items.map((item) => item.toJson()).toList(),
    'returnReason': returnReason,
  };
}
