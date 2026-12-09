import 'package:flutter/material.dart';

import '../../../../app/app_settings.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/product_art.dart';
import '../../../account/presentation/viewmodels/account_view_model.dart';
import '../../../account/presentation/views/address_page.dart';
import '../viewmodels/cart_view_model.dart';

class CartPage extends StatelessWidget {
  const CartPage({
    super.key,
    required this.cartViewModel,
    required this.accountViewModel,
    required this.onBrowse,
  });

  final CartViewModel cartViewModel;
  final AccountViewModel accountViewModel;
  final VoidCallback onBrowse;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: cartViewModel,
      builder: (context, _) {
        final items = cartViewModel.items;
        final english = AppSettingsScope.of(context).isEnglish;
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 30, 20, 14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Transform.translate(
                  offset: const Offset(0, 16),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              english ? 'Basket' : 'Sepetim',
                              style: TextStyle(
                                color: PawsyPalette.text(context),
                                fontSize: 27,
                                fontWeight: FontWeight.w900,
                                letterSpacing: -0.6,
                              ),
                            ),
                          ),
                          if (items.isNotEmpty)
                            TextButton.icon(
                              onPressed: () => _confirmClear(context),
                              icon: const Icon(
                                Icons.delete_sweep_outlined,
                                size: 18,
                              ),
                              label: Text(english ? 'Clear' : 'Boşalt'),
                            ),
                        ],
                      ),
                      const SizedBox(height: 5),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          items.isEmpty
                              ? (english
                                    ? 'Items chosen for your pet will appear here.'
                                    : 'Dostun için seçtiklerin burada görünür.')
                              : (english
                                    ? '${cartViewModel.itemCount} items in your basket'
                                    : '${cartViewModel.itemCount} ürün sepetinde'),
                          style: TextStyle(
                            color: PawsyPalette.muted(context),
                            fontSize: 13,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 38),
                if (items.isEmpty)
                  Expanded(child: _emptyCart(context, english))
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
                  _summary(context, english),
                ],
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _emptyCart(BuildContext context, bool english) => Center(
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 118,
          height: 118,
          decoration: BoxDecoration(
            color: PawsyPalette.soft(context),
            shape: BoxShape.circle,
          ),
          child: Icon(
            Icons.shopping_bag_outlined,
            color: PawsyPalette.accent(context),
            size: 47,
          ),
        ),
        const SizedBox(height: 18),
        Text(
          english ? 'Your basket is empty' : 'Sepetin pati pati boş',
          style: TextStyle(
            color: PawsyPalette.text(context),
            fontSize: 18,
            fontWeight: FontWeight.w900,
          ),
        ),
        const SizedBox(height: 7),
        Text(
          english
              ? 'Shall we find something lovely for your pet?'
              : 'Dostuna güzel bir şeyler bulalım mı?',
          style: TextStyle(color: PawsyPalette.muted(context), fontSize: 13),
        ),
        const SizedBox(height: 18),
        FilledButton.icon(
          onPressed: onBrowse,
          icon: const Icon(Icons.pets_rounded, size: 17),
          label: Text(english ? 'Explore products' : 'Kataloğu keşfet'),
          style: FilledButton.styleFrom(
            backgroundColor: PawsyColors.forest,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 13),
          ),
        ),
      ],
    ),
  );

  Widget _summary(BuildContext context, bool english) => Container(
    padding: const EdgeInsets.all(17),
    decoration: BoxDecoration(
      color: PawsyPalette.surface(context),
      borderRadius: BorderRadius.circular(22),
    ),
    child: Column(
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                english ? 'Total' : 'Toplam',
                style: TextStyle(
                  color: PawsyPalette.muted(context),
                  fontSize: 13,
                ),
              ),
            ),
            Text(
              '\u20BA${cartViewModel.total.toStringAsFixed(2)}',
              style: TextStyle(
                color: PawsyPalette.text(context),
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
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute<void>(
                builder: (_) => AddressPage(
                  accountViewModel: accountViewModel,
                  cartViewModel: cartViewModel,
                  checkout: true,
                ),
              ),
            ),
            style: FilledButton.styleFrom(
              backgroundColor: PawsyColors.forest,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
            child: Text(
              english ? 'Continue to checkout' : 'Alışverişi tamamla',
              style: const TextStyle(fontWeight: FontWeight.w800),
            ),
          ),
        ),
        const SizedBox(height: 7),
        Text(
          english
              ? 'Enter your address and payment details to place your order.'
              : 'Siparişini tamamlamak için adres ve ödeme bilgilerini gir.',
          style: TextStyle(color: PawsyPalette.muted(context), fontSize: 10),
        ),
      ],
    ),
  );

  Future<void> _confirmClear(BuildContext context) async {
    final shouldClear = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          AppSettingsScope.of(context).isEnglish
              ? 'Clear the basket?'
              : 'Sepet boşaltılsın mı?',
        ),
        content: Text(
          AppSettingsScope.of(context).isEnglish
              ? 'All items will be removed.'
              : 'Sepetteki tüm ürünler kaldırılacak.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(
              AppSettingsScope.of(context).isEnglish ? 'Cancel' : 'Vazgeç',
            ),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(
              AppSettingsScope.of(context).isEnglish
                  ? 'Clear basket'
                  : 'Sepeti boşalt',
            ),
          ),
        ],
      ),
    );
    if (shouldClear == true) cartViewModel.clear();
  }
}

class _CartProductTile extends StatelessWidget {
  const _CartProductTile({required this.line, required this.cartViewModel});

  final CartLine line;
  final CartViewModel cartViewModel;

  @override
  Widget build(BuildContext context) {
    final product = line.product;
    final english = AppSettingsScope.of(context).isEnglish;
    return Container(
      padding: const EdgeInsets.all(11),
      decoration: BoxDecoration(
        color: PawsyPalette.surface(context),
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
                  style: TextStyle(
                    color: PawsyPalette.text(context),
                    fontSize: 13,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  '\u20BA${product.price.toStringAsFixed(2)}',
                  style: TextStyle(
                    color: PawsyPalette.accent(context),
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
                        style: TextStyle(
                          color: PawsyPalette.text(context),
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
                const SizedBox(height: 5),
                Text(
                  english
                      ? 'Subtotal: \u20BA${line.subtotal.toStringAsFixed(2)}'
                      : 'Ara toplam: \u20BA${line.subtotal.toStringAsFixed(2)}',
                  style: TextStyle(
                    color: PawsyPalette.accent(context),
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            tooltip: 'Sepetten çıkar',
            onPressed: () => cartViewModel.remove(product),
            icon: Icon(
              Icons.delete_outline_rounded,
              color: PawsyPalette.muted(context),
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
        color: PawsyPalette.soft(context),
        borderRadius: BorderRadius.circular(9),
      ),
      child: Icon(icon, size: 16, color: PawsyPalette.text(context)),
    ),
  );
}
