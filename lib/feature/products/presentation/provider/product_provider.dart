import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riksa/core/network/dio_clients.dart';
import 'package:riksa/feature/products/data/datasource/products_remote_datasrc.dart';
import 'package:riksa/feature/products/data/repository/prodcuts_repository_impl.dart';
import 'package:riksa/feature/products/domain/entities/products.dart';
import 'package:riksa/feature/products/domain/repository/products_repository.dart';
import 'package:riksa/feature/products/domain/usecase/get_produccts_usecase.dart';

// providers for dependency injection
// each provider is always depend on another provider
final dioClientProvider = Provider<DioClient>((ref) {
  return DioClient.withdefaults();
});
final productsRemoteDataSourceProvider = Provider<ProductsRemoteDataSource>((
  ref,
) {
  final dioClient = ref.read(dioClientProvider);
  return ProductsRemoteDataSourceImpl(dioClient: dioClient);
});
final repositoryProvider = Provider<ProductsRepository>((ref) {
  final remoteDataSource = ref.read(productsRemoteDataSourceProvider);
  return ProductsRepositoryImpl(remoteDataSource: remoteDataSource);
});
final getProductProvider = Provider<GetProductsUseCase>((ref) {
  final repository = ref.read(repositoryProvider);
  return GetProductsUseCase(repository);
});
final productsProvider = FutureProvider<List<ProductEntity>>((ref) async {
  final getProduct = ref.read(getProductProvider);
  return await getProduct();
});
