import 'package:flutter/material.dart';

import '../../../../app/app_settings.dart';
import '../../../cart/presentation/viewmodels/cart_view_model.dart';
import '../../../cart/presentation/views/cart_page.dart';
import '../../../catalog/presentation/viewmodels/catalog_view_model.dart';
import '../../../catalog/presentation/views/catalog_page.dart';
import '../../../catalog/presentation/views/favorites_page.dart';
import 'profile_page.dart';

class HomeShell extends StatefulWidget {
  const HomeShell({
    super.key,
    required this.catalogViewModel,
    required this.cartViewModel,
  });

  final CatalogViewModel catalogViewModel;
  final CartViewModel cartViewModel;

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final english = AppSettingsScope.of(context).isEnglish;
    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: [
          CatalogPage(
            catalogViewModel: widget.catalogViewModel,
            cartViewModel: widget.cartViewModel,
          ),
          FavoritesPage(
            catalogViewModel: widget.catalogViewModel,
            cartViewModel: widget.cartViewModel,
            onBrowse: () => setState(() => _selectedIndex = 0),
            onProductTap: (product) => Navigator.pushNamed(context, '/product-detail', arguments: product),
          ),
          CartPage(
            cartViewModel: widget.cartViewModel,
            onBrowse: () => setState(() => _selectedIndex = 0),
          ),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) {
          if (index == 3) {
            _openProfile();
          } else {
            setState(() => _selectedIndex = index);
          }
        },
        destinations: [
          NavigationDestination(
            icon: Icon(Icons.explore_outlined),
            selectedIcon: Icon(Icons.explore_rounded),
            label: english ? 'Explore' : 'Keşfet',
          ),
          NavigationDestination(
            icon: _FavoritesIcon(catalogViewModel: widget.catalogViewModel, selected: false),
            selectedIcon: _FavoritesIcon(catalogViewModel: widget.catalogViewModel, selected: true),
            label: english ? 'Favorites' : 'Beğenilenler',
          ),
          NavigationDestination(
            icon: _CartIcon(
              cartViewModel: widget.cartViewModel,
              selected: false,
            ),
            selectedIcon: _CartIcon(
              cartViewModel: widget.cartViewModel,
              selected: true,
            ),
            label: english ? 'Basket' : 'Sepetim',
          ),
          NavigationDestination(
            icon: const Icon(Icons.person_outline_rounded),
            selectedIcon: const Icon(Icons.person_rounded),
            label: english ? 'Profile' : 'Profil',
          ),
        ],
      ),
    );
  }

  void _openProfile() {
    Navigator.push(context, MaterialPageRoute<void>(
      builder: (_) => ProfilePage(catalogViewModel: widget.catalogViewModel, cartViewModel: widget.cartViewModel),
    ));
  }
}

class _FavoritesIcon extends StatelessWidget {
  const _FavoritesIcon({required this.catalogViewModel, required this.selected});
  final CatalogViewModel catalogViewModel;
  final bool selected;
  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: catalogViewModel,
    builder: (context, _) => Badge(
      isLabelVisible: catalogViewModel.favorites.isNotEmpty,
      label: Text('${catalogViewModel.favorites.length}'),
      child: Icon(selected ? Icons.favorite_rounded : Icons.favorite_border_rounded),
    ),
  );
}

class _CartIcon extends StatelessWidget {
  const _CartIcon({required this.cartViewModel, required this.selected});

  final CartViewModel cartViewModel;
  final bool selected;

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: cartViewModel,
    builder: (context, _) => Badge(
      isLabelVisible: cartViewModel.itemCount > 0,
      label: Text('${cartViewModel.itemCount}'),
      child: Icon(
        selected ? Icons.shopping_bag_rounded : Icons.shopping_bag_outlined,
      ),
    ),
  );
}
