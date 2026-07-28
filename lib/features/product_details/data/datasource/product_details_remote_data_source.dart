import '../models/product_details_dto.dart';

abstract class ProductDetailsRemoteDataSource {

  Future<ProductDetailsDto> getProductDetails(
      int id,
      );

}