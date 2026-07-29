

import '../../../../core/database/database.dart';
import '../../../home/domain/entities/product.dart';
import '../../domain/repository/search_repository.dart';
import '../datasource/search_remote_data_source.dart';

class SearchRepositoryImpl
    implements SearchRepository {

  final SearchRemoteDataSource remoteDataSource;

  SearchRepositoryImpl(this.remoteDataSource);

  // @override
  // Future<List<Product>> searchProducts(
  //     String query,
  //     ) async {
  //
  //   final response =
  //   await remoteDataSource.searchProducts(query);
  //   return response.products.map((e) => e.toEntity()).toList();
  //
  //   // return response.products.toEntityList();
  //
  // }

}