import 'package:flutter/material.dart';

import '../../../../app/app_settings.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../cart/presentation/viewmodels/cart_view_model.dart';
import '../../domain/entities/product.dart';
import '../viewmodels/catalog_view_model.dart';
import '../widgets/product_card.dart';

class FavoritesPage extends StatelessWidget {
  const FavoritesPage({
    super.key,
    required this.catalogViewModel,
    required this.cartViewModel,
    required this.onBrowse,
    required this.onProductTap,
  });

  final CatalogViewModel catalogViewModel;
  final CartViewModel cartViewModel;
  final VoidCallback onBrowse;
  final ValueChanged<Product> onProductTap;

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: catalogViewModel,
    builder: (context, _) {
      final products = catalogViewModel.favorites;
      final english = AppSettingsScope.of(context).isEnglish;
      return SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Transform.translate(
              offset: const Offset(0, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 32, 20, 5),
                    child: Text(
                      english ? 'Favorites' : 'Beğendiklerim',
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 0, 20, 18),
                    child: Text(
                      english
                          ? '${products.length} saved products'
                          : '${products.length} ürün kaydedildi',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ),
                ],
              ),
            ),
            if (products.isNotEmpty) const SizedBox(height: 16),
            if (products.isEmpty)
              Expanded(
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.all(32),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.favorite_border_rounded,
                          size: 54,
                          color: PawsyColors.leaf,
                        ),
                        const SizedBox(height: 14),
                        Text(
                          english ? 'No favorites yet' : 'Henüz favorin yok',
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 7),
                        Text(
                          english
                              ? 'Tap the heart on any product to save it here.'
                              : 'Beğendiğin ürünleri kalp simgesinden buraya ekleyebilirsin.',
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 15),
                        FilledButton.icon(
                          onPressed: onBrowse,
                          icon: const Icon(Icons.explore_rounded),
                          label: Text(
                            english ? 'Explore products' : 'Ürünleri keşfet',
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              )
            else
              Expanded(
                child: GridView.builder(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
                  itemCount: products.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 0.72,
                  ),
                  itemBuilder: (context, index) => ProductCard(
                    product: products[index],
                    cartViewModel: cartViewModel,
                    isFavorite: catalogViewModel.isFavorite(products[index].id),
                    onFavoriteTap: () =>
                        catalogViewModel.toggleFavorite(products[index]),
                    onTap: () => onProductTap(products[index]),
                  ),
                ),
              ),
          ],
        ),
      );
    },
  );
}
