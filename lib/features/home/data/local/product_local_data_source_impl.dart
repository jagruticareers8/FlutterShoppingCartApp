import '../../../../core/database/database.dart';
import 'product_local_data_source.dart';

class ProductLocalDataSourceImpl implements ProductLocalDataSource {
  final AppDatabase database;

  ProductLocalDataSourceImpl({
    required this.database,
  });

  @override
  Future<List<ProductLocalData>> getProducts() {
    return database.getAllProducts();
  }

  @override
  Future<ProductLocalData?> getProductById(int id) {
    return database.getProductById(id);
  }

  @override
  Future<void> saveProducts(
      List<ProductLocalCompanion> products,
      ) {
    return database.insertProducts(products);
  }

  @override
  Future<void> saveProduct(
      ProductLocalCompanion product,
      ) {
    return database.insertProduct(product);
  }

  @override
  Future<void> clearProducts() {
    return database.clearProducts();
  }
  @override
  Future<void> updateCache(String key) {
    return database.updateCache(key);
  }

  @override
  Future<int?> getLastUpdated(String key) {
    return database.getLastUpdated(key);
  }
}