import 'package:flutter/material.dart';

import '../../../cart/presentation/viewmodels/cart_view_model.dart';
import '../../../cart/presentation/views/cart_page.dart';
import '../../../catalog/presentation/viewmodels/catalog_view_model.dart';
import '../../../catalog/presentation/views/catalog_page.dart';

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
    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: [
          CatalogPage(
            catalogViewModel: widget.catalogViewModel,
            cartViewModel: widget.cartViewModel,
          ),
          CartPage(
            cartViewModel: widget.cartViewModel,
            onBrowse: () => setState(() => _selectedIndex = 0),
          ),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) =>
            setState(() => _selectedIndex = index),
        destinations: [
          const NavigationDestination(
            icon: Icon(Icons.explore_outlined),
            selectedIcon: Icon(Icons.explore_rounded),
            label: 'Keşfet',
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
            label: 'Sepetim',
          ),
        ],
      ),
    );
  }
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
