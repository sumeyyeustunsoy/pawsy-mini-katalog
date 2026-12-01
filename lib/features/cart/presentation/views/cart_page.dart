import 'package:flutter/material.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/product_art.dart';
import '../viewmodels/cart_view_model.dart';

class CartPage extends StatelessWidget {
  const CartPage({
    super.key,
    required this.cartViewModel,
    required this.onBrowse,
  });

  final CartViewModel cartViewModel;
  final VoidCallback onBrowse;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: cartViewModel,
      builder: (context, _) {
        final items = cartViewModel.items;
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 18, 20, 14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Sepetim',
                  style: TextStyle(
                    color: PawsyColors.ink,
                    fontSize: 27,
                    fontWeight: FontWeight.w900,
                    letterSpacing: -0.6,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  items.isEmpty
                      ? 'Dostun için seçtiklerin burada görünür.'
                      : '${cartViewModel.itemCount} ürün sepetinde',
                  style: const TextStyle(
                    color: PawsyColors.muted,
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 22),
                if (items.isEmpty)
                  Expanded(child: _emptyCart(context))
                else ...[
                  Expanded(
                    child: ListView.separated(
                      itemCount: items.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 12),
                      itemBuilder: (context, index) {
                        final line = items[index];
                        return _CartProductTile(
                          line: line,
                          cartViewModel: cartViewModel,
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 12),
                  _summary(context),
                ],
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _emptyCart(BuildContext context) => Center(
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 118,
          height: 118,
          decoration: const BoxDecoration(
            color: Color(0xFFE7EEE6),
            shape: BoxShape.circle,
          ),
          child: const Icon(
            Icons.shopping_bag_outlined,
            color: PawsyColors.leaf,
            size: 47,
          ),
        ),
        const SizedBox(height: 18),
        const Text(
          'Sepetin pati pati boş',
          style: TextStyle(
            color: PawsyColors.ink,
            fontSize: 18,
            fontWeight: FontWeight.w900,
          ),
        ),
        const SizedBox(height: 7),
        const Text(
          'Dostuna güzel bir şeyler bulalım mı?',
          style: TextStyle(color: PawsyColors.muted, fontSize: 13),
        ),
        const SizedBox(height: 18),
        FilledButton.icon(
          onPressed: onBrowse,
          icon: const Icon(Icons.pets_rounded, size: 17),
          label: const Text('Kataloğu keşfet'),
          style: FilledButton.styleFrom(
            backgroundColor: PawsyColors.forest,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 13),
          ),
        ),
      ],
    ),
  );

  Widget _summary(BuildContext context) => Container(
    padding: const EdgeInsets.all(17),
    decoration: BoxDecoration(
      color: PawsyColors.paper,
      borderRadius: BorderRadius.circular(22),
    ),
    child: Column(
      children: [
        Row(
          children: [
            const Expanded(
              child: Text(
                'Toplam',
                style: TextStyle(color: PawsyColors.muted, fontSize: 13),
              ),
            ),
            Text(
              '\u20BA${cartViewModel.total.toStringAsFixed(2)}',
              style: const TextStyle(
                color: PawsyColors.ink,
                fontSize: 18,
                fontWeight: FontWeight.w900,
              ),
            ),
          ],
        ),
        const SizedBox(height: 13),
        SizedBox(
          width: double.infinity,
          height: 50,
          child: FilledButton(
            onPressed: () => _showDemoMessage(context),
            style: FilledButton.styleFrom(
              backgroundColor: PawsyColors.forest,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
            child: const Text(
              'Alışverişi tamamla',
              style: TextStyle(fontWeight: FontWeight.w800),
            ),
          ),
        ),
        const SizedBox(height: 7),
        const Text(
          'Eğitim amaçlı sepet simülasyonudur.',
          style: TextStyle(color: PawsyColors.muted, fontSize: 10),
        ),
      ],
    ),
  );

  void _showDemoMessage(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Bu projede gerçek ödeme alınmaz.'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}

class _CartProductTile extends StatelessWidget {
  const _CartProductTile({required this.line, required this.cartViewModel});

  final CartLine line;
  final CartViewModel cartViewModel;

  @override
  Widget build(BuildContext context) {
    final product = line.product;
    return Container(
      padding: const EdgeInsets.all(11),
      decoration: BoxDecoration(
        color: PawsyColors.paper,
        borderRadius: BorderRadius.circular(21),
      ),
      child: Row(
        children: [
          ProductArt(product: product, size: 68),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: PawsyColors.ink,
                    fontSize: 13,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  '\u20BA${product.price.toStringAsFixed(2)}',
                  style: const TextStyle(
                    color: PawsyColors.forest,
                    fontSize: 13,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 7),
                Row(
                  children: [
                    _QuantityButton(
                      icon: Icons.remove_rounded,
                      onTap: () => cartViewModel.decrease(product),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: Text(
                        '${line.quantity}',
                        style: const TextStyle(
                          color: PawsyColors.ink,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    _QuantityButton(
                      icon: Icons.add_rounded,
                      onTap: () => cartViewModel.add(product),
                    ),
                  ],
                ),
              ],
            ),
          ),
          IconButton(
            tooltip: 'Sepetten çıkar',
            onPressed: () => cartViewModel.remove(product),
            icon: const Icon(
              Icons.delete_outline_rounded,
              color: PawsyColors.muted,
            ),
          ),
        ],
      ),
    );
  }
}

class _QuantityButton extends StatelessWidget {
  const _QuantityButton({required this.icon, required this.onTap});

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => InkWell(
    onTap: onTap,
    borderRadius: BorderRadius.circular(9),
    child: Container(
      width: 26,
      height: 26,
      decoration: BoxDecoration(
        color: const Color(0xFFEAF0E9),
        borderRadius: BorderRadius.circular(9),
      ),
      child: Icon(icon, size: 16, color: PawsyColors.forest),
    ),
  );
}
