import '../../domain/entities/product.dart';
import '../../domain/repositories/product_repository.dart';
import '../datasources/product_local_data_source.dart';
import '../datasources/product_remote_data_source.dart';

class ProductRepositoryImpl implements ProductRepository {
  const ProductRepositoryImpl({
    required ProductRemoteDataSource remoteDataSource,
    required ProductLocalDataSource localDataSource,
  }) : _remoteDataSource = remoteDataSource,
       _localDataSource = localDataSource;

  final ProductRemoteDataSource _remoteDataSource;
  final ProductLocalDataSource _localDataSource;

  @override
  Future<List<Product>> getProducts() async {
    final localProducts = await _localDataSource.getProducts();
    try {
      final remoteProducts = await _remoteDataSource.getProducts();
      final petProducts = remoteProducts.where(_isPetProduct).toList();
      final productsById = {
        for (final product in localProducts) product.id: product,
      };
      for (final product in petProducts) {
        productsById.putIfAbsent(product.id, () => product);
      }
      return productsById.values.toList();
    } catch (_) {
      // İnternet/API kullanılamıyorsa katalog yerel JSON'dan açılır.
    }
    return localProducts;
  }

  bool _isPetProduct(Product product) {
    final searchable =
        '${product.name} ${product.category} ${product.description}'
            .toLowerCase();
    const petTerms = [
      'pet',
      'dog',
      'cat',
      'puppy',
      'kitten',
      'leash',
      'collar',
      'toy',
      'bowl',
      'bed',
      'food',
      'paw',
      'köpek',
      'kedi',
      'tasması',
      'oyuncak',
      'mama',
      'yatak',
      'pati',
    ];
    return petTerms.any(searchable.contains);
  }
}
