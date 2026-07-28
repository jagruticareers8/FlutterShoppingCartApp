import '../entities/product_details.dart';

abstract class ProductDetailsRepository {
  Future<ProductDetails> getProductDetails(int id);
}