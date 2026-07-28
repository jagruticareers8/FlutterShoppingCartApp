import 'package:dio/dio.dart';

import '../../../../core/network/api_endpoints.dart';
import '../../../home/data/models/product_response_dto.dart';
import 'search_remote_data_source.dart';

class SearchRemoteDataSourceImpl
    implements SearchRemoteDataSource {

  final Dio dio;

  SearchRemoteDataSourceImpl(this.dio);

  @override
  Future<ProductResponseDto> searchProducts(
      String query,
      ) async {

    final response = await dio.get(

      ApiEndpoints.search,

      queryParameters: {
        "q": query,
      },

    );

    return ProductResponseDto.fromJson(
      response.data,
    );

  }

}