import '../entities/product_details.dart';
import '../repository/product_details_repository.dart';

class GetProductDetailsUseCase {
  final ProductDetailsRepository repository;

  GetProductDetailsUseCase(this.repository);

  Future<ProductDetails> call(int id) {
    return repository.getProductDetails(id);
  }
}