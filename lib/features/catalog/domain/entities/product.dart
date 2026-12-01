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
}
