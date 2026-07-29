import '../../../../core/constants/app_constants.dart';
import '../../../../core/network/network_info.dart';
import '../../domain/entities/product.dart';
import '../../domain/repository/home_repository.dart';

import '../datasource/home_remote_data_source.dart';
import '../local/product_local_data_source.dart';
import '../mapper/product_local_mapper.dart';

class HomeRepositoryImpl implements HomeRepository {
  final HomeRemoteDataSource remoteDataSource;
  final ProductLocalDataSource localDataSource;
  final NetworkInfo networkInfo;
  HomeRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
    required this.networkInfo,
  });

  @override
  Future<List<Product>> getProducts() async {

    // Device is offline
    if (!await networkInfo.isConnected) {
      print("No Internet");
      return _getCachedProducts();

    }
    print("Internet Available");
    //--------------------------------------------------------
    // CHECK CACHE
    //--------------------------------------------------------
    final lastUpdated = await localDataSource.getLastUpdated(
      AppConstants.homeProducts,
    );
    print("Checking Cache...");

    if (lastUpdated != null) {
      final cacheTime =
      DateTime.fromMillisecondsSinceEpoch(lastUpdated);

      final difference =
      DateTime.now().difference(cacheTime);

      if (difference < AppConstants.cacheDuration) {
        final cached = await _getCachedProducts();

        if (cached.isNotEmpty) {
          return cached;
        }
      }
    }

    //--------------------------------------------------------
    // FETCH FROM API
    //--------------------------------------------------------
    try {
      print("Calling API...");
      final response = await remoteDataSource.getProducts();
      print("Saving into Drift...");
      await localDataSource.saveProducts(
        response.products
            .map((e) => e.toCompanion())
            .toList(),
      );
      print("Products saved into Drift");
      print("Updating Cache...");
      await localDataSource.updateCache(
        AppConstants.homeProducts,
      );
      print("Returning SQLite Data...");
      return _getCachedProducts();

    } catch (e,s) {
      //--------------------------------------------------------
      // API FAILED
      //--------------------------------------------------------
      // return _getCachedProducts();
      print("====================");
      print(e);
      print(s);

      rethrow;

    }
  }

  //----------------------------------------------------------
  // PRIVATE
  //----------------------------------------------------------

  Future<List<Product>> _getCachedProducts() async {
    final products = await localDataSource.getProducts();
    print(
        "Cached Products Count : ${products.length}");
    return products
        .map((e) => e.toEntity())
        .toList();
  }

}