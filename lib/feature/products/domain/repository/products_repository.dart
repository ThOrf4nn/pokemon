import 'package:riksa/feature/products/domain/entities/products.dart';

// make abstract class for repository
abstract class ProductsRepository {
  Future<List<ProductEntity>> getProducts();
}
