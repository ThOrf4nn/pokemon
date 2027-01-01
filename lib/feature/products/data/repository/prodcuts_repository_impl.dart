import 'package:riksa/feature/products/data/datasource/products_remote_datasrc.dart';
import 'package:riksa/feature/products/domain/entities/products.dart';
import 'package:riksa/feature/products/domain/repository/products_repository.dart';

class ProductsRepositoryImpl implements ProductsRepository {
  final ProductsRemoteDataSource remoteDataSource;

  ProductsRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<ProductEntity>> getProducts() async {
    try {
      final products = await remoteDataSource.getProducts();
      return products;
    } catch (e) {
      throw Exception('Failed to load products: $e');
    }
  }
}
