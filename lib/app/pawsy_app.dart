import 'package:flutter/material.dart';

import 'app_settings.dart';
import '../features/account/presentation/viewmodels/account_view_model.dart';
import '../features/cart/presentation/viewmodels/cart_view_model.dart';
import '../features/catalog/data/datasources/product_local_data_source.dart';
import '../features/catalog/data/datasources/product_remote_data_source.dart';
import '../features/catalog/data/repositories/product_repository_impl.dart';
import '../features/catalog/domain/entities/product.dart';
import '../features/catalog/domain/usecases/get_products.dart';
import '../features/catalog/presentation/viewmodels/catalog_view_model.dart';
import '../features/catalog/presentation/views/product_detail_page.dart';
import '../features/home/presentation/views/home_shell.dart';
import '../core/theme/app_theme.dart';

class PawsyApp extends StatefulWidget {
  const PawsyApp({super.key});

  @override
  State<PawsyApp> createState() => _PawsyAppState();
}

class _PawsyAppState extends State<PawsyApp> {
  bool _isDark = false;
  bool _isEnglish = false;
  late final CartViewModel _cartViewModel;
  late final AccountViewModel _accountViewModel;
  late final CatalogViewModel _catalogViewModel;

  @override
  void initState() {
    super.initState();
    _cartViewModel = CartViewModel();
    _accountViewModel = AccountViewModel();
    final repository = ProductRepositoryImpl(
      remoteDataSource: ProductRemoteDataSource(),
      localDataSource: ProductLocalDataSource(),
    );
    _catalogViewModel = CatalogViewModel(GetProducts(repository));
  }

  @override
  void dispose() {
    _catalogViewModel.dispose();
    _cartViewModel.dispose();
    _accountViewModel.dispose();
    super.dispose();
  }

  Route<dynamic> _onGenerateRoute(RouteSettings settings) {
    if (settings.name == '/product-detail') {
      final product = settings.arguments! as Product;
      return MaterialPageRoute<void>(
        settings: settings,
        builder: (_) => ProductDetailPage(
          product: product,
          cartViewModel: _cartViewModel,
          catalogViewModel: _catalogViewModel,
        ),
      );
    }

    return MaterialPageRoute<void>(
      settings: settings,
      builder: (_) => HomeShell(
        catalogViewModel: _catalogViewModel,
        cartViewModel: _cartViewModel,
        accountViewModel: _accountViewModel,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pawsy',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: _isDark ? ThemeMode.dark : ThemeMode.light,
      initialRoute: '/',
      onGenerateRoute: _onGenerateRoute,
      builder: (context, child) => AppSettingsScope(
        isDark: _isDark,
        isEnglish: _isEnglish,
        onDarkChanged: (value) => setState(() => _isDark = value),
        onLanguageChanged: (value) => setState(() => _isEnglish = value),
        child: child ?? const SizedBox.shrink(),
      ),
    );
  }
}
