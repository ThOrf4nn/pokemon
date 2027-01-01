import 'package:riksa/feature/products/domain/entities/products.dart';
import 'package:riksa/feature/products/domain/repository/products_repository.dart';

// Use case class to get products from the repository
class GetProductsUseCase {
  final ProductsRepository repository;
  GetProductsUseCase(this.repository);

  Future<List<ProductEntity>> call() async {
    return await repository.getProducts();
  }
}
