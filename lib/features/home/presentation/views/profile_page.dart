import 'package:flutter/material.dart';

import '../../../../app/app_settings.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../cart/presentation/viewmodels/cart_view_model.dart';
import '../../../catalog/presentation/viewmodels/catalog_view_model.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({
    super.key,
    required this.catalogViewModel,
    required this.cartViewModel,
  });
  final CatalogViewModel catalogViewModel;
  final CartViewModel cartViewModel;

  @override
  Widget build(BuildContext context) {
    final settings = AppSettingsScope.of(context);
    final english = settings.isEnglish;
    return AnimatedBuilder(
      animation: Listenable.merge([catalogViewModel, cartViewModel]),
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
