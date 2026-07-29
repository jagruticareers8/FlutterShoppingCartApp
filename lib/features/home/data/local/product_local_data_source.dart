import '../../../../core/database/database.dart';

abstract interface class ProductLocalDataSource {
  /// Get all cached products
  Future<List<ProductLocalData>> getProducts();

  /// Get product by id
  Future<ProductLocalData?> getProductById(int id);

  /// Save products
  Future<void> saveProducts(
      List<ProductLocalCompanion> products,
      );

  /// Save single product
  Future<void> saveProduct(
      ProductLocalCompanion product,
      );

  /// Clear all cached products
  Future<void> clearProducts();

  Future<void> updateCache(String key);

  Future<int?> getLastUpdated(String key);
}