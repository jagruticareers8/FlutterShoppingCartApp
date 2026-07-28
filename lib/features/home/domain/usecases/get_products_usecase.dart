import '../../data/repository/home_repository_impl.dart';
import '../entities/product.dart';
import '../repository/home_repository.dart';

class GetProductsUseCase {

  final HomeRepository repository;

  GetProductsUseCase(this.repository);

  Future<List<Product>> call() {

    return repository.getProducts();

  }

}