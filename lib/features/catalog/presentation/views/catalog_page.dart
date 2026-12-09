import 'package:flutter/material.dart';

import '../../../../app/app_settings.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../cart/presentation/viewmodels/cart_view_model.dart';
import '../../domain/entities/product.dart';
import '../viewmodels/catalog_view_model.dart';
import '../widgets/product_card.dart';

class CatalogPage extends StatefulWidget {
  const CatalogPage({
    super.key,
    required this.catalogViewModel,
    required this.cartViewModel,
  });

  final CatalogViewModel catalogViewModel;
  final CartViewModel cartViewModel;

  @override
  State<CatalogPage> createState() => _CatalogPageState();
}

class _CatalogPageState extends State<CatalogPage> {
  final _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _openProduct(Product product) {
    Navigator.pushNamed(context, '/product-detail', arguments: product);
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: widget.catalogViewModel,
      builder: (context, _) {
        final viewModel = widget.catalogViewModel;
        final english = AppSettingsScope.of(context).isEnglish;
        return SafeArea(
          child: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(child: _header(context)),
              SliverToBoxAdapter(child: _hero(english)),
              SliverToBoxAdapter(
                child: _searchField(context, viewModel, english),
              ),
              SliverToBoxAdapter(child: _sectionHeading(context, english)),
              SliverToBoxAdapter(child: _categoryList(context, viewModel)),
              SliverToBoxAdapter(
                child: _productsHeading(context, viewModel, english),
              ),
              if (viewModel.isLoading)
                const SliverFillRemaining(
                  hasScrollBody: false,
                  child: Center(child: CircularProgressIndicator()),
                )
              else if (viewModel.errorMessage != null)
                SliverFillRemaining(
                  hasScrollBody: false,
                  child: _message(
                    context: context,
                    icon: Icons.pets_rounded,
                    message: viewModel.errorMessage!,
                    action: TextButton.icon(
                      onPressed: viewModel.loadProducts,
                      icon: const Icon(Icons.refresh_rounded),
                      label: const Text('Yeniden dene'),
                    ),
                  ),
                )
              else if (viewModel.visibleProducts.isEmpty)
                SliverFillRemaining(
                  hasScrollBody: false,
                  child: _message(
                    context: context,
                    icon: Icons.search_off_rounded,
                    message: english
                        ? 'No products match this search.'
                        : 'Bu aramada ürün bulamadık.',
                  ),
                )
              else
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        final columns = constraints.maxWidth > 700 ? 3 : 2;
                        return GridView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: viewModel.visibleProducts.length,
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: columns,
                                crossAxisSpacing: 12,
                                mainAxisSpacing: 12,
                                childAspectRatio: 0.72,
                              ),
                          itemBuilder: (context, index) {
                            final product = viewModel.visibleProducts[index];
                            return ProductCard(
                              product: product,
                              cartViewModel: widget.cartViewModel,
                              isFavorite: viewModel.isFavorite(product.id),
                              onFavoriteTap: () =>
                                  viewModel.toggleFavorite(product),
                              onTap: () => _openProduct(product),
                            );
                          },
                        );
                      },
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }

  Widget _header(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(20, 28, 20, 18),
    child: Transform.translate(
      offset: const Offset(0, 16),
      child: Row(
        children: [
          Container(
            width: 43,
            height: 43,
            decoration: BoxDecoration(
              color: PawsyColors.forest,
              borderRadius: BorderRadius.circular(15),
            ),
            child: const Icon(
              Icons.pets_rounded,
              color: Colors.white,
              size: 22,
            ),
          ),
          const SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'pawsy',
                style: TextStyle(
                  color: PawsyPalette.text(context),
                  fontSize: 21,
                  height: 1,
                  fontWeight: FontWeight.w900,
                  letterSpacing: -0.8,
                ),
              ),
              SizedBox(height: 4),
              Text(
                'PET ESSENTIALS',
                style: TextStyle(
                  color: PawsyPalette.muted(context),
                  fontSize: 9,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1.4,
                ),
              ),
            ],
          ),
          const Spacer(),
        ],
      ),
    ),
  );

  Widget _hero(bool english) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 20),
    child: LayoutBuilder(
      builder: (context, constraints) {
        final petImageSize = (constraints.maxWidth * 0.36).clamp(100.0, 132.0);
        return Container(
          height: 190,
          decoration: BoxDecoration(
            color: PawsyColors.forest,
            borderRadius: BorderRadius.circular(28),
          ),
          clipBehavior: Clip.antiAlias,
          child: Stack(
            children: [
              Positioned(
                right: -25,
                top: -42,
                child: Container(
                  width: 180,
                  height: 180,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.07),
                    shape: BoxShape.circle,
                  ),
                ),
              ),
              Positioned(
                right: 16,
                bottom: 16,
                child: Container(
                  width: petImageSize,
                  height: petImageSize,
                  decoration: const BoxDecoration(
                    color: Color(0xFFE9C9A8),
                    shape: BoxShape.circle,
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    '🐶',
                    style: TextStyle(fontSize: petImageSize * 0.59),
                  ),
                ),
              ),
              Positioned(
                left: 20,
                right: petImageSize + 27,
                top: 22,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: PawsyColors.coral,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        english ? 'PAW-SOME PICKS' : 'PATİ DOSTU SEÇKİ',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 9,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 1,
                        ),
                      ),
                    ),
                    const SizedBox(height: 11),
                    Text(
                      english
                          ? 'Thoughtful picks\nfor lovely pets.'
                          : 'Patili dostlara\nsevgi dolu seçimler.',
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w900,
                        fontSize: 18,
                        height: 1.16,
                        letterSpacing: -0.4,
                      ),
                    ),
                    const SizedBox(height: 7),
                    Text(
                      english
                          ? 'Play, care and comfort in one place.'
                          : 'Oyun, bakım ve konfor bir arada.',
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.78),
                        fontSize: 10,
                      ),
                    ),
                  ],
                ),
              ),
              Positioned(
                right: 22,
                top: 19,
                child: Icon(
                  Icons.favorite_rounded,
                  size: 24,
                  color: PawsyColors.coral.withValues(alpha: 0.95),
                ),
              ),
            ],
          ),
        );
      },
    ),
  );

  Widget _searchField(
    BuildContext context,
    CatalogViewModel viewModel,
    bool english,
  ) => Padding(
    padding: const EdgeInsets.fromLTRB(20, 20, 20, 22),
    child: TextField(
      controller: _searchController,
      onChanged: viewModel.search,
      decoration: InputDecoration(
        hintText: english
            ? 'Search products or categories'
            : 'Ürün veya kategori ara',
        hintStyle: TextStyle(color: PawsyPalette.muted(context), fontSize: 13),
        prefixIcon: const Icon(Icons.search_rounded, color: PawsyColors.forest),
        suffixIcon: _searchController.text.isEmpty
            ? null
            : IconButton(
                onPressed: () {
                  _searchController.clear();
                  viewModel.search('');
                },
                icon: const Icon(Icons.close_rounded),
              ),
        filled: true,
        fillColor: PawsyPalette.surface(context),
        contentPadding: const EdgeInsets.symmetric(vertical: 15),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: BorderSide.none,
        ),
      ),
    ),
  );

  Widget _sectionHeading(BuildContext context, bool english) => Padding(
    padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
    child: Text(
      english ? 'What does your pet need?' : 'Dostun ne arıyor?',
      style: TextStyle(
        color: PawsyPalette.text(context),
        fontSize: 17,
        fontWeight: FontWeight.w800,
      ),
    ),
  );

  Widget _categoryList(BuildContext context, CatalogViewModel viewModel) =>
      SizedBox(
        height: 45,
        child: ListView.separated(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          scrollDirection: Axis.horizontal,
          itemCount: viewModel.categories.length,
          separatorBuilder: (_, __) => const SizedBox(width: 8),
          itemBuilder: (context, index) {
            final category = viewModel.categories[index];
            final isSelected = category == viewModel.selectedCategory;
            return ChoiceChip(
              label: Text(category),
              selected: isSelected,
              onSelected: (_) => viewModel.selectCategory(category),
              showCheckmark: false,
              selectedColor: PawsyColors.forest,
              backgroundColor: PawsyPalette.surface(context),
              labelStyle: TextStyle(
                color: isSelected ? Colors.white : PawsyPalette.text(context),
                fontWeight: FontWeight.w700,
                fontSize: 12,
              ),
              side: BorderSide.none,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
            );
          },
        ),
      );

  Widget _productsHeading(
    BuildContext context,
    CatalogViewModel viewModel,
    bool english,
  ) => Padding(
    padding: const EdgeInsets.fromLTRB(20, 22, 20, 22),
    child: Row(
      children: [
        Expanded(
          child: Text(
            english ? 'Pet favorites' : 'Pati dostlarının favorileri',
            style: TextStyle(
              color: PawsyPalette.text(context),
              fontSize: 17,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
        Text(
          english
              ? '${viewModel.visibleProducts.length} products'
              : '${viewModel.visibleProducts.length} ürün',
          style: TextStyle(color: PawsyPalette.muted(context), fontSize: 11),
        ),
        PopupMenuButton<CatalogSortOrder>(
          tooltip: english ? 'Sort products' : 'Ürünleri sırala',
          initialValue: viewModel.sortOrder,
          icon: const Icon(Icons.sort_rounded),
          onSelected: viewModel.setSortOrder,
          itemBuilder: (context) => [
            PopupMenuItem(
              value: CatalogSortOrder.recommended,
              child: Text(english ? 'Recommended' : 'Önerilen sıralama'),
            ),
            PopupMenuItem(
              value: CatalogSortOrder.priceLowToHigh,
              child: Text(english ? 'Price: low to high' : 'Fiyat: artan'),
            ),
            PopupMenuItem(
              value: CatalogSortOrder.priceHighToLow,
              child: Text(english ? 'Price: high to low' : 'Fiyat: azalan'),
            ),
          ],
        ),
      ],
    ),
  );

  Widget _message({
    required BuildContext context,
    required IconData icon,
    required String message,
    Widget? action,
  }) => Center(
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: PawsyColors.leaf, size: 38),
        const SizedBox(height: 12),
        Text(message, style: TextStyle(color: PawsyPalette.muted(context))),
        if (action != null) action,
      ],
    ),
  );
}
