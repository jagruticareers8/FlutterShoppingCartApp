import 'package:dio/dio.dart';

import '../../../../core/network/api_endpoints.dart';
import '../models/product_response_dto.dart';
import 'home_remote_data_source.dart';

class HomeRemoteDataSourceImpl implements HomeRemoteDataSource {

  final Dio dio;

  HomeRemoteDataSourceImpl(this.dio);

  @override
  Future<ProductResponseDto> getProducts() async {

    final Response response = await dio.get(
      ApiEndpoints.products,
    );

    return ProductResponseDto.fromJson(response.data);

  }
}