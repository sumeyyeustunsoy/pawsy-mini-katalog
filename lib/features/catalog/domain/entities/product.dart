class Product {
  const Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.category,
    required this.emoji,
    this.imageUrl = '',
    this.isFeatured = false,
  });

  final int id;
  final String name;
  final String description;
  final double price;
  final String category;
  final String emoji;
  final String imageUrl;
  final bool isFeatured;

  factory Product.fromJson(Map<String, dynamic> json) => Product(
    id: (json['id'] as num).toInt(),
    name: json['name'] as String,
    description: json['description'] as String,
    price: (json['price'] as num).toDouble(),
    category: json['category'] as String,
    emoji: json['emoji'] as String,
    imageUrl: json['imageUrl'] as String? ?? '',
    isFeatured: json['featured'] as bool? ?? false,
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'description': description,
    'price': price,
    'category': category,
    'emoji': emoji,
    'imageUrl': imageUrl,
    'featured': isFeatured,
  };
}
