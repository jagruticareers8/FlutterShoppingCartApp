import '../../domain/entities/product_details.dart';
import '../../domain/repository/product_details_repository.dart';
import '../datasource/product_details_remote_data_source.dart';
import '../mapper/product_details_mapper.dart';

class ProductDetailsRepositoryImpl
    implements ProductDetailsRepository {

  final ProductDetailsRemoteDataSource remoteDataSource;

  ProductDetailsRepositoryImpl(
      this.remoteDataSource,
      );

  @override
  Future<ProductDetails> getProductDetails(
      int id,
      ) async {

    final dto = await remoteDataSource.getProductDetails(
      id,
    );

    return dto.toEntity();

  }

}