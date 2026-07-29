import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';

import '../core/database/database.dart';
import '../core/database/database_service.dart';
import '../core/network/dio_client.dart';
import '../core/network/network_info.dart';
import '../features/home/data/datasource/home_remote_data_source.dart';
import '../features/home/data/datasource/home_remote_data_source_impl.dart';
import '../features/home/data/local/product_local_data_source.dart';
import '../features/home/data/local/product_local_data_source_impl.dart';
import '../features/home/data/repository/home_repository_impl.dart';
import '../features/home/domain/repository/home_repository.dart';
import '../features/home/domain/usecases/get_products_usecase.dart';
import '../features/home/presentation/bloc/home_bloc.dart';
import '../features/product_details/data/datasource/product_details_remote_data_source.dart';
import '../features/product_details/data/datasource/product_details_remote_data_source_impl.dart';
import '../features/product_details/data/repository/product_details_repository_impl.dart';
import '../features/product_details/domain/repository/product_details_repository.dart';
import '../features/product_details/domain/usecases/get_product_details_usecase.dart';
import '../features/product_details/presentation/bloc/product_details_bloc.dart';
import '../features/search/data/datasource/search_remote_data_source.dart';
import '../features/search/data/datasource/search_remote_data_source_impl.dart';
import '../features/search/data/repository/search_repository_impl.dart';
import '../features/search/domain/repository/search_repository.dart';
import '../features/search/domain/usecases/search_products_usecase.dart';
import '../features/search/presentation/bloc/search_bloc.dart';

final getIt = GetIt.instance;

Future<void> configureDependencies() async {

  /// Dio
  getIt.registerLazySingleton<Dio>(
        () => DioClient.dio,
  );

  // Database
  getIt.registerLazySingleton<AppDatabase>(
        () => AppDatabase(),
  );

  getIt.registerLazySingleton(
        () => Connectivity(),
  );

  getIt.registerLazySingleton<NetworkInfo>(
        () => NetworkInfoImpl(
      getIt<Connectivity>(),
    ),
  );
// Local Data Source
  getIt.registerLazySingleton<ProductLocalDataSource>(
        () => ProductLocalDataSourceImpl(
      database: getIt<AppDatabase>(),
    ),
  );

  ///Home Remote Data Source
  getIt.registerLazySingleton<HomeRemoteDataSource>(
        () => HomeRemoteDataSourceImpl(
      getIt<Dio>(),
    ),
  );


  getIt.registerLazySingleton<HomeRepository>(
        () => HomeRepositoryImpl(
          remoteDataSource: getIt<HomeRemoteDataSource>(),
          localDataSource: getIt<ProductLocalDataSource>(),
          networkInfo: getIt<NetworkInfo>(),
    ),
  );

  /// Home UseCase
  getIt.registerLazySingleton(
        () => GetProductsUseCase(
      getIt<HomeRepository>(),
    ),
  );
///Home Bloc
  getIt.registerFactory(
        () => HomeBloc(
      getIt<GetProductsUseCase>(),
    ),
  );


  getIt.registerFactory(
        () => ProductDetailsBloc(
      getIt<GetProductDetailsUseCase>(),
    ),
  );
  /// Product Details Remote

  getIt.registerLazySingleton<ProductDetailsRemoteDataSource>(

        () => ProductDetailsRemoteDataSourceImpl(

      getIt(),

    ),

  );

  /// Product Details Repository

  getIt.registerLazySingleton<ProductDetailsRepository>(

        () => ProductDetailsRepositoryImpl(

      getIt(),

    ),

  );

  /// Product Details UseCase

  getIt.registerLazySingleton(

        () => GetProductDetailsUseCase(

      getIt(),

    ),

  );

  getIt.registerFactory(
        () => SearchBloc(
      getIt<SearchProductsUseCase>(),
    ),
  );
  getIt.registerLazySingleton<SearchRemoteDataSource>(
        () => SearchRemoteDataSourceImpl(
      getIt(),
    ),
  );

  getIt.registerLazySingleton<SearchRepository>(
        () => SearchRepositoryImpl(
      getIt(),
    ),
  );

  getIt.registerLazySingleton(
        () => SearchProductsUseCase(
      getIt(),
    ),
  );

}