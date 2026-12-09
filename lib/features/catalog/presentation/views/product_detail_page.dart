import 'package:flutter/material.dart';

import '../../../../app/app_settings.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/product_art.dart';
import '../../../cart/presentation/viewmodels/cart_view_model.dart';
import '../../domain/entities/product.dart';
import '../viewmodels/catalog_view_model.dart';
import '../widgets/product_card.dart';

class ProductDetailPage extends StatefulWidget {
  const ProductDetailPage({
    super.key,
    required this.product,
    required this.cartViewModel,
    required this.catalogViewModel,
  });

  final Product product;
  final CartViewModel cartViewModel;
  final CatalogViewModel catalogViewModel;

  @override
  State<ProductDetailPage> createState() => _ProductDetailPageState();
}

class _ProductDetailPageState extends State<ProductDetailPage> {
  bool _justAdded = false;

  Future<void> _addToCart() async {
    widget.cartViewModel.add(widget.product);
    setState(() => _justAdded = true);
    await Future<void>.delayed(const Duration(milliseconds: 1500));
    if (mounted) setState(() => _justAdded = false);
  }

  @override
  Widget build(BuildContext context) {
    final english = AppSettingsScope.of(context).isEnglish;
    return Scaffold(
      backgroundColor: PawsyPalette.canvas(context),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: CustomScrollView(
                slivers: [
                  SliverToBoxAdapter(child: _topBar(context)),
                  SliverToBoxAdapter(child: _productVisual()),
                  SliverToBoxAdapter(child: _details(context)),
                  SliverToBoxAdapter(child: _relatedProducts(context)),
                ],
              ),
            ),
            _bottomAction(context, english),
          ],
        ),
      ),
    );
  }

  Widget _topBar(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(18, 24, 18, 12),
    child: Row(
      children: [
        IconButton.filledTonal(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back_rounded),
          style: IconButton.styleFrom(
            backgroundColor: PawsyPalette.surface(context),
            foregroundColor: PawsyPalette.text(context),
          ),
        ),
        const Spacer(),
        Text(
          AppSettingsScope.of(context).isEnglish
              ? 'Pawsy picks'
              : 'Pawsy seçkisi',
          style: TextStyle(
            color: PawsyPalette.muted(context),
            fontSize: 10,
            fontWeight: FontWeight.w900,
            letterSpacing: 1.6,
          ),
        ),
        const Spacer(),
        AnimatedBuilder(
          animation: widget.catalogViewModel,
          builder: (context, _) => IconButton(
            tooltip: widget.catalogViewModel.isFavorite(widget.product.id)
                ? 'Beğenilerimden çıkar'
                : 'Beğenilerime ekle',
            onPressed: () =>
                widget.catalogViewModel.toggleFavorite(widget.product),
            icon: Icon(
              widget.catalogViewModel.isFavorite(widget.product.id)
                  ? Icons.favorite_rounded
                  : Icons.favorite_border_rounded,
              color: PawsyPalette.accent(context),
            ),
          ),
        ),
      ],
    ),
  );

  Widget _productVisual() => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 20),
    child: Container(
      height: 270,
      decoration: BoxDecoration(
        color: productColors[widget.product.id % productColors.length],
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
          ProductArt(product: widget.product, size: 188),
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
                widget.product.category.toUpperCase(),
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
    padding: const EdgeInsets.fromLTRB(24, 28, 24, 30),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.product.name,
          style: TextStyle(
            color: PawsyPalette.text(context),
            fontSize: 27,
            height: 1.12,
            fontWeight: FontWeight.w900,
            letterSpacing: -0.7,
          ),
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 8),
          decoration: BoxDecoration(
            color: PawsyPalette.soft(context),
            borderRadius: BorderRadius.circular(13),
          ),
          child: Text(
            '\u20BA${widget.product.price.toStringAsFixed(2)}',
            style: TextStyle(
              color: PawsyPalette.accent(context),
              fontSize: 18,
              fontWeight: FontWeight.w900,
            ),
          ),
        ),
        const SizedBox(height: 30),
        Text(
          AppSettingsScope.of(context).isEnglish
              ? 'About this product'
              : 'Ürün hakkında',
          style: TextStyle(
            color: PawsyPalette.text(context),
            fontSize: 17,
            fontWeight: FontWeight.w900,
          ),
        ),
        const SizedBox(height: 10),
        Text(
          widget.product.description,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            fontSize: 14,
            height: 1.65,
            color: PawsyPalette.muted(context),
          ),
        ),
        const SizedBox(height: 24),
        Text(
          AppSettingsScope.of(context).isEnglish
              ? 'The Pawsy selection'
              : 'Pawsy seçkisi',
          style: TextStyle(
            color: PawsyPalette.text(context),
            fontSize: 14,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 11),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: const [
            _DetailTag(icon: Icons.pets_rounded, label: 'Pati dostu'),
            _DetailTag(
              icon: Icons.spa_outlined,
              label: '\u00d6zenle se\u00e7ildi',
            ),
          ],
        ),
      ],
    ),
  );
  Widget _bottomAction(BuildContext context, bool english) => Container(
    padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
    decoration: BoxDecoration(
      color: PawsyPalette.surface(context),
      border: Border(top: BorderSide(color: PawsyPalette.line(context))),
    ),
    child: SizedBox(
      width: double.infinity,
      height: 54,
      child: FilledButton.icon(
        onPressed: _addToCart,
        icon: Icon(
          _justAdded ? Icons.check_rounded : Icons.shopping_bag_outlined,
        ),
        label: AnimatedSwitcher(
          duration: const Duration(milliseconds: 180),
          child: Text(
            _justAdded
                ? (english ? 'Added to basket' : 'Sepete eklendi')
                : (english ? 'Add to basket' : 'Sepete ekle'),
            key: ValueKey(_justAdded),
            style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 15),
          ),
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

  Widget _relatedProducts(BuildContext context) {
    final english = AppSettingsScope.of(context).isEnglish;
    final related = widget.catalogViewModel.products
        .where(
          (product) =>
              product.id != widget.product.id &&
              product.category == widget.product.category,
        )
        .take(8)
        .toList();
    if (related.isEmpty) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.only(bottom: 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 0, 24, 20),
            child: Text(
              english ? 'You may also like' : 'Bunlar da ilgini çekebilir',
              style: TextStyle(
                color: PawsyPalette.text(context),
                fontSize: 17,
                fontWeight: FontWeight.w900,
              ),
            ),
          ),
          SizedBox(
            height: 252,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              scrollDirection: Axis.horizontal,
              itemCount: related.length,
              separatorBuilder: (_, __) => const SizedBox(width: 12),
              itemBuilder: (context, index) {
                final product = related[index];
                return SizedBox(
                  width: 174,
                  child: ProductCard(
                    product: product,
                    cartViewModel: widget.cartViewModel,
                    isFavorite: widget.catalogViewModel.isFavorite(product.id),
                    onFavoriteTap: () =>
                        widget.catalogViewModel.toggleFavorite(product),
                    onTap: () => Navigator.pushNamed(
                      context,
                      '/product-detail',
                      arguments: product,
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _DetailTag extends StatelessWidget {
  const _DetailTag({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 8),
    decoration: BoxDecoration(
      color: PawsyPalette.surface(context),
      borderRadius: BorderRadius.circular(14),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: PawsyPalette.accent(context), size: 15),
        const SizedBox(width: 6),
        Text(
          label,
          style: TextStyle(
            color: PawsyPalette.text(context),
            fontSize: 11,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    ),
  );
}
