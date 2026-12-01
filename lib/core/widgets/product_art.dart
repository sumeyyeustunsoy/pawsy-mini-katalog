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
          if (product.imageUrl.isEmpty)
            Text(product.emoji, style: TextStyle(fontSize: size * 0.46))
          else
            ClipRRect(
              borderRadius: BorderRadius.circular(size * 0.2),
              child: Image.network(
                product.imageUrl,
                width: size * 0.72,
                height: size * 0.72,
                fit: BoxFit.contain,
                errorBuilder: (_, __, ___) => Text(
                  product.emoji,
                  style: TextStyle(fontSize: size * 0.46),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
