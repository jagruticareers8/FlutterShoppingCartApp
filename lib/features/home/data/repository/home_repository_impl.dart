import '../../domain/entities/product.dart';
import '../../domain/repository/home_repository.dart';
import '../datasource/home_remote_data_source.dart';
import '../mapper/product_mapper.dart';

class HomeRepositoryImpl implements HomeRepository {

  final HomeRemoteDataSource remoteDataSource;

  HomeRepositoryImpl(this.remoteDataSource);

  @override
  Future<List<Product>> getProducts() async {

    final response = await remoteDataSource.getProducts();

    return response.products.toEntityList();

  }

}