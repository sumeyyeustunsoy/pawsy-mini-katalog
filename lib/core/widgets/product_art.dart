import 'package:flutter/material.dart';

import '../../features/catalog/domain/entities/product.dart';
import '../theme/app_theme.dart';

const productColors = <Color>[
  Color(0xFFE8D7C5),
  Color(0xFFD8E6DA),
  Color(0xFFF3D7CD),
  Color(0xFFE4E0F1),
  Color(0xFFE9E8C9),
  Color(0xFFD7E8EB),
];

class ProductArt extends StatelessWidget {
  const ProductArt({super.key, required this.product, this.size = 78});

  final Product product;
  final double size;

  Color get _background => productColors[product.id % productColors.length];

  String get _imageAsset {
    final configuredPath = product.imageUrl;
    if (configuredPath.startsWith('assets/images/product_') &&
        configuredPath.endsWith('.png')) {
      return configuredPath;
    }
    final imageNumber = ((product.id - 1) % 10) + 1;
    return 'assets/images/product_${imageNumber.toString().padLeft(2, '0')}.png';
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: _background,
        borderRadius: BorderRadius.circular(size * 0.28),
      ),
      alignment: Alignment.center,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Icon(
            Icons.pets_rounded,
            size: size * 0.64,
            color: PawsyColors.ink.withValues(alpha: 0.08),
          ),
          ClipRRect(
            borderRadius: BorderRadius.circular(size * 0.2),
            child: Image.asset(
              _imageAsset,
              width: size * 0.72,
              height: size * 0.72,
              fit: BoxFit.contain,
              errorBuilder: (_, __, ___) => _emojiFallback(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _emojiFallback() =>
      Text(product.emoji, style: TextStyle(fontSize: size * 0.46));
}
