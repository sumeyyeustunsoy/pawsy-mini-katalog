import 'package:flutter/material.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/product_art.dart';
import '../../../cart/presentation/viewmodels/cart_view_model.dart';
import '../../domain/entities/product.dart';

class ProductDetailPage extends StatelessWidget {
  const ProductDetailPage({
    super.key,
    required this.product,
    required this.cartViewModel,
  });

  final Product product;
  final CartViewModel cartViewModel;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: PawsyColors.cream,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: CustomScrollView(
                slivers: [
                  SliverToBoxAdapter(child: _topBar(context)),
                  SliverToBoxAdapter(child: _productVisual()),
                  SliverToBoxAdapter(child: _details(context)),
                ],
              ),
            ),
            _bottomAction(context),
          ],
        ),
      ),
    );
  }

  Widget _topBar(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(18, 8, 18, 12),
    child: Row(
      children: [
        IconButton.filledTonal(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back_rounded),
          style: IconButton.styleFrom(
            backgroundColor: PawsyColors.paper,
            foregroundColor: PawsyColors.ink,
          ),
        ),
        const Spacer(),
        const Text(
          'ÜRÜN DETAYI',
          style: TextStyle(
            color: PawsyColors.muted,
            fontSize: 10,
            fontWeight: FontWeight.w900,
            letterSpacing: 1.6,
          ),
        ),
        const Spacer(),
        const SizedBox(width: 48),
      ],
    ),
  );

  Widget _productVisual() => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 20),
    child: Container(
      height: 270,
      decoration: BoxDecoration(
        color: productColors[product.id % productColors.length],
        borderRadius: BorderRadius.circular(30),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned(
            right: 18,
            top: 18,
            child: Icon(
              Icons.pets_rounded,
              size: 90,
              color: PawsyColors.ink.withValues(alpha: 0.08),
            ),
          ),
          ProductArt(product: product, size: 188),
          Positioned(
            left: 16,
            top: 16,
            child: Container(
              decoration: BoxDecoration(
                color: PawsyColors.paper.withValues(alpha: 0.88),
                borderRadius: BorderRadius.circular(20),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
              child: Text(
                product.category.toUpperCase(),
                style: const TextStyle(
                  color: PawsyColors.forest,
                  fontSize: 9,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 1,
                ),
              ),
            ),
          ),
        ],
      ),
    ),
  );

  Widget _details(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(22, 24, 22, 20),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Text(
                product.name,
                style: const TextStyle(
                  color: PawsyColors.ink,
                  fontSize: 25,
                  fontWeight: FontWeight.w900,
                  letterSpacing: -0.6,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Text(
              '\u20BA${product.price.toStringAsFixed(2)}',
              style: const TextStyle(
                color: PawsyColors.forest,
                fontSize: 20,
                fontWeight: FontWeight.w900,
              ),
            ),
          ],
        ),
        const SizedBox(height: 18),
        const Text(
          'Dostun için neden güzel?',
          style: TextStyle(
            color: PawsyColors.ink,
            fontSize: 15,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          product.description,
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        const SizedBox(height: 18),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: const [
            _DetailTag(
              icon: Icons.favorite_outline_rounded,
              label: 'Dost dostu',
            ),
            _DetailTag(icon: Icons.spa_outlined, label: 'Özenle seçildi'),
          ],
        ),
      ],
    ),
  );

  Widget _bottomAction(BuildContext context) => Container(
    padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
    decoration: const BoxDecoration(
      color: PawsyColors.paper,
      border: Border(top: BorderSide(color: PawsyColors.line)),
    ),
    child: SizedBox(
      width: double.infinity,
      height: 54,
      child: FilledButton.icon(
        onPressed: () {
          cartViewModel.add(product);
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('${product.name} sepete eklendi'),
              behavior: SnackBarBehavior.floating,
            ),
          );
        },
        icon: const Icon(Icons.shopping_bag_outlined),
        label: const Text(
          'Sepete ekle',
          style: TextStyle(fontWeight: FontWeight.w800, fontSize: 15),
        ),
        style: FilledButton.styleFrom(
          backgroundColor: PawsyColors.forest,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(17),
          ),
        ),
      ),
    ),
  );
}

class _DetailTag extends StatelessWidget {
  const _DetailTag({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 8),
    decoration: BoxDecoration(
      color: PawsyColors.paper,
      borderRadius: BorderRadius.circular(14),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: PawsyColors.leaf, size: 15),
        const SizedBox(width: 6),
        Text(
          label,
          style: const TextStyle(
            color: PawsyColors.ink,
            fontSize: 11,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    ),
  );
}
