class CustomerProfile {
  const CustomerProfile({
    this.name = '',
    this.phone = '',
    this.city = '',
    this.district = '',
    this.address = '',
    this.cardHolder = '',
    this.cardLastFour = '',
  });

  final String name;
  final String phone;
  final String city;
  final String district;
  final String address;
  final String cardHolder;
  final String cardLastFour;

  CustomerProfile copyWith({
    String? name,
    String? phone,
    String? city,
    String? district,
    String? address,
    String? cardHolder,
    String? cardLastFour,
  }) => CustomerProfile(
    name: name ?? this.name,
    phone: phone ?? this.phone,
    city: city ?? this.city,
    district: district ?? this.district,
    address: address ?? this.address,
    cardHolder: cardHolder ?? this.cardHolder,
    cardLastFour: cardLastFour ?? this.cardLastFour,
  );

  factory CustomerProfile.fromJson(Map<String, dynamic> json) =>
      CustomerProfile(
        name: json['name'] as String? ?? '',
        phone: json['phone'] as String? ?? '',
        city: json['city'] as String? ?? '',
        district: json['district'] as String? ?? '',
        address: json['address'] as String? ?? '',
        cardHolder: json['cardHolder'] as String? ?? '',
        cardLastFour: json['cardLastFour'] as String? ?? '',
      );

  Map<String, dynamic> toJson() => {
    'name': name,
    'phone': phone,
    'city': city,
    'district': district,
    'address': address,
    'cardHolder': cardHolder,
    'cardLastFour': cardLastFour,
  };
}
