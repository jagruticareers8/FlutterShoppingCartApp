import 'package:dio/dio.dart';

import '../../../../core/network/api_endpoints.dart';
import '../models/product_details_dto.dart';
import 'product_details_remote_data_source.dart';

class ProductDetailsRemoteDataSourceImpl
    implements ProductDetailsRemoteDataSource {

  final Dio dio;

  ProductDetailsRemoteDataSourceImpl(
      this.dio,
      );

  @override
  Future<ProductDetailsDto> getProductDetails(
      int id,
      ) async {

    final response = await dio.get(
      "${ApiEndpoints.products}/$id",
    );

    return ProductDetailsDto.fromJson(
      response.data,
    );

  }

}