import '../models/product_response_dto.dart';

abstract class HomeRemoteDataSource {
  Future<ProductResponseDto> getProducts();
}