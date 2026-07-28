import '../../../home/data/models/product_response_dto.dart';

abstract class SearchRemoteDataSource {

  Future<ProductResponseDto> searchProducts(
      String query,
      );

}