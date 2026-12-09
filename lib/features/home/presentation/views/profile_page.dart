import 'package:flutter/material.dart';

import '../../../../app/app_settings.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../account/presentation/viewmodels/account_view_model.dart';
import '../../../account/presentation/views/address_page.dart';
import '../../../account/presentation/views/card_page.dart';
import '../../../account/presentation/views/order_history_page.dart';
import '../../../cart/presentation/viewmodels/cart_view_model.dart';
import '../../../catalog/presentation/viewmodels/catalog_view_model.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({
    super.key,
    required this.catalogViewModel,
    required this.cartViewModel,
    required this.accountViewModel,
  });
  final CatalogViewModel catalogViewModel;
  final CartViewModel cartViewModel;
  final AccountViewModel accountViewModel;

  @override
  Widget build(BuildContext context) {
    final settings = AppSettingsScope.of(context);
    final english = settings.isEnglish;
    return AnimatedBuilder(
      animation: Listenable.merge([
        catalogViewModel,
        cartViewModel,
        accountViewModel,
      ]),
      builder: (context, _) => Scaffold(
        appBar: AppBar(
          toolbarHeight: 68,
          title: Transform.translate(
            offset: const Offset(0, 16),
            child: Text(english ? 'My profile' : 'Profilim'),
          ),
        ),
        body: ListView(
          padding: const EdgeInsets.fromLTRB(20, 32, 20, 20),
          children: [
            Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                color: PawsyColors.forest,
                borderRadius: BorderRadius.circular(26),
              ),
              child: const Row(
                children: [
                  CircleAvatar(
                    radius: 29,
                    backgroundColor: Colors.white24,
                    child: Icon(
                      Icons.person_rounded,
                      color: Colors.white,
                      size: 30,
                    ),
                  ),
                  SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Pawsy dostu',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'Mini katalog profilin',
                          style: TextStyle(color: Colors.white70),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            Row(
              children: [
                Expanded(
                  child: _StatCard(
                    icon: Icons.favorite_rounded,
                    title: english ? 'Favorites' : 'Beğenilen',
                    value: '${catalogViewModel.favorites.length}',
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _StatCard(
                    icon: Icons.shopping_bag_rounded,
                    title: english ? 'In basket' : 'Sepette',
                    value: '${cartViewModel.itemCount}',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 26),
            Text(
              english ? 'Orders & delivery' : 'Sipariş ve teslimat',
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: 8),
            _ProfileAction(
              icon: Icons.receipt_long_outlined,
              title: english
                  ? 'Order history & returns'
                  : 'Sipariş geçmişi ve iadeler',
              subtitle: english
                  ? '${accountViewModel.orders.length} demo orders'
                  : '${accountViewModel.orders.length} demo sipariş',
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute<void>(
                  builder: (_) =>
                      OrderHistoryPage(accountViewModel: accountViewModel),
                ),
              ),
            ),
            _ProfileAction(
              icon: Icons.location_on_outlined,
              title: english ? 'Delivery address' : 'Teslimat adresim',
              subtitle: accountViewModel.profile.address.isEmpty
                  ? (english ? 'Add an address' : 'Adres ekle')
                  : '${accountViewModel.profile.district}, ${accountViewModel.profile.city}',
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute<void>(
                  builder: (_) =>
                      AddressPage(accountViewModel: accountViewModel),
                ),
              ),
            ),
            _ProfileAction(
              icon: Icons.credit_card_outlined,
              title: english ? 'Saved demo card' : 'Kayıtlı demo kartı',
              subtitle: accountViewModel.profile.cardLastFour.isEmpty
                  ? (english ? 'Add a card' : 'Kart ekle')
                  : '•••• ${accountViewModel.profile.cardLastFour}',
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute<void>(
                  builder: (_) => CardPage(accountViewModel: accountViewModel),
                ),
              ),
            ),
            const SizedBox(height: 22),
            Text(
              english ? 'Preferences' : 'Tercihler',
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: 8),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              secondary: const Icon(Icons.dark_mode_outlined),
              title: Text(english ? 'Dark mode' : 'Karanlık mod'),
              subtitle: Text(
                english
                    ? 'Use a darker appearance'
                    : 'Daha koyu bir görünüm kullan',
              ),
              value: settings.isDark,
              onChanged: settings.onDarkChanged,
            ),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.language_rounded),
              title: Text(english ? 'Language' : 'Dil'),
              subtitle: Text(english ? 'English' : 'Türkçe'),
              trailing: DropdownButton<bool>(
                value: settings.isEnglish,
                underline: const SizedBox.shrink(),
                items: const [
                  DropdownMenuItem(value: false, child: Text('Türkçe')),
                  DropdownMenuItem(value: true, child: Text('English')),
                ],
                onChanged: (value) {
                  if (value != null) settings.onLanguageChanged(value);
                },
              ),
            ),
            const SizedBox(height: 22),
            Text(
              english ? 'About Pawsy' : 'Pawsy hakkında',
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: 8),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.pets_rounded),
              title: const Text('Pawsy Mini Katalog'),
              subtitle: Text(
                english
                    ? 'Products for pets · v1.0'
                    : 'Evcil dostlar için seçilmiş ürünler · v1.0',
              ),
            ),
            Padding(
              padding: EdgeInsets.only(top: 12),
              child: Text(
                english
                    ? 'This app is for learning. Basket and checkout are demonstrations only.'
                    : 'Bu uygulama eğitim amaçlıdır. Sepet ve ödeme ekranı gerçek alışveriş yapmaz.',
                style: TextStyle(
                  color: PawsyPalette.muted(context),
                  fontSize: 12,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ProfileAction extends StatelessWidget {
  const _ProfileAction({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => ListTile(
    contentPadding: EdgeInsets.zero,
    leading: Icon(icon, color: PawsyPalette.accent(context)),
    title: Text(title),
    subtitle: Text(subtitle, maxLines: 1, overflow: TextOverflow.ellipsis),
    trailing: const Icon(Icons.chevron_right_rounded),
    onTap: onTap,
  );
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.icon,
    required this.title,
    required this.value,
  });
  final IconData icon;
  final String title;
  final String value;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: PawsyPalette.surface(context),
      borderRadius: BorderRadius.circular(20),
    ),
    child: Row(
      children: [
        Icon(icon, color: PawsyPalette.accent(context)),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                value,
                style: const TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.w900,
                ),
              ),
              Text(
                title,
                style: TextStyle(
                  color: PawsyPalette.muted(context),
                  fontSize: 11,
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}
