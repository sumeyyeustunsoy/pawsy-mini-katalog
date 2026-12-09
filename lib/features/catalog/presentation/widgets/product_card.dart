import 'package:flutter/material.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/product_art.dart';
import '../../../cart/presentation/viewmodels/cart_view_model.dart';
import '../../domain/entities/product.dart';

class ProductCard extends StatelessWidget {
  const ProductCard({
    super.key,
    required this.product,
    required this.cartViewModel,
    required this.onTap,
    this.isFavorite = false,
    this.onFavoriteTap,
  });

  final Product product;
  final CartViewModel cartViewModel;
  final VoidCallback onTap;
  final bool isFavorite;
  final VoidCallback? onFavoriteTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: PawsyPalette.surface(context),
      borderRadius: BorderRadius.circular(24),
      child: Stack(
        children: [
          Positioned.fill(
            child: InkWell(
              borderRadius: BorderRadius.circular(24),
              onTap: onTap,
              child: Padding(
                padding: const EdgeInsets.all(10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              color:
                                  productColors[product.id %
                                      productColors.length],
                              borderRadius: BorderRadius.circular(18),
                            ),
                            child: Center(
                              child: ProductArt(product: product, size: 90),
                            ),
                          ),
                          Positioned(
                            top: 8,
                            left: 8,
                            child: DecoratedBox(
                              decoration: BoxDecoration(
                                color: PawsyPalette.surface(
                                  context,
                                ).withValues(alpha: 0.94),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 9,
                                  vertical: 5,
                                ),
                                child: Text(
                                  product.category,
                                  style: TextStyle(
                                    color: PawsyPalette.text(context),
                                    fontSize: 10,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 11),
                    Text(
                      product.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: PawsyPalette.text(context),
                        fontWeight: FontWeight.w800,
                        fontSize: 13,
                      ),
                    ),
                    const SizedBox(height: 7),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            _price(product.price),
                            style: TextStyle(
                              color: PawsyPalette.accent(context),
                              fontWeight: FontWeight.w800,
                              fontSize: 14,
                            ),
                          ),
                        ),
                        AnimatedBuilder(
                          animation: cartViewModel,
                          builder: (context, _) {
                            final quantity = cartViewModel.quantityFor(
                              product.id,
                            );
                            if (quantity == 0) {
                              return _QuantityButton(
                                icon: Icons.add_rounded,
                                onTap: () => cartViewModel.add(product),
                                filled: true,
                              );
                            }

                            return Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                _QuantityButton(
                                  icon: Icons.remove_rounded,
                                  onTap: () => cartViewModel.decrease(product),
                                ),
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                  ),
                                  child: Text(
                                    '$quantity',
                                    style: TextStyle(
                                      color: PawsyPalette.text(context),
                                      fontSize: 13,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                ),
                                _QuantityButton(
                                  icon: Icons.add_rounded,
                                  onTap: () => cartViewModel.add(product),
                                ),
                              ],
                            );
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
          if (onFavoriteTap != null)
            Positioned(
              top: 5,
              right: 5,
              child: Material(
                color: PawsyPalette.surface(context).withValues(alpha: 0.94),
                shape: const CircleBorder(),
                child: IconButton(
                  tooltip: isFavorite
                      ? 'Beğenilerimden çıkar'
                      : 'Beğenilerime ekle',
                  visualDensity: VisualDensity.compact,
                  onPressed: onFavoriteTap,
                  icon: Icon(
                    isFavorite
                        ? Icons.favorite_rounded
                        : Icons.favorite_border_rounded,
                    color: isFavorite
                        ? PawsyColors.coral
                        : PawsyPalette.accent(context),
                    size: 19,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  String _price(double value) => '\u20BA${value.toStringAsFixed(2)}';
}

class _QuantityButton extends StatelessWidget {
  const _QuantityButton({
    required this.icon,
    required this.onTap,
    this.filled = false,
  });

  final IconData icon;
  final VoidCallback onTap;
  final bool filled;

  @override
  Widget build(BuildContext context) => Material(
    color: filled ? PawsyPalette.action(context) : PawsyPalette.soft(context),
    borderRadius: BorderRadius.circular(9),
    child: InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(9),
      child: SizedBox(
        width: 28,
        height: 28,
        child: Icon(
          icon,
          size: 17,
          color: filled ? Colors.white : PawsyPalette.text(context),
        ),
      ),
    ),
  );
}
