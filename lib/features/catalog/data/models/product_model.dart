import '../../domain/entities/product.dart';

class ProductModel extends Product {
  const ProductModel({
    required super.id,
    required super.name,
    required super.description,
    required super.price,
    required super.category,
    required super.emoji,
    super.imageUrl,
    super.isFeatured,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    final rawId = json['id'];
    final rawPrice = json['price'];
    final image =
        json['imageUrl'] ??
        json['image_url'] ??
        json['image'] ??
        json['thumbnail'];

    return ProductModel(
      id: rawId is int ? rawId : int.tryParse('$rawId') ?? 0,
      name: '${json['name'] ?? json['title'] ?? 'Ürün'}',
      description:
          '${json['description'] ?? 'Patili dostların için özenle seçildi.'}',
      price: rawPrice is num
          ? rawPrice.toDouble()
          : double.tryParse('$rawPrice') ?? 0,
      category: '${json['category'] ?? 'Diğer'}',
      emoji: '${json['emoji'] ?? '🐾'}',
      imageUrl: image is String ? image : '',
      isFeatured: json['featured'] == true || json['isFeatured'] == true,
    );
  }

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

