

import '../../../../core/database/database.dart';
import '../entities/product.dart';

abstract class HomeRepository {

  Future<List<Product>> getProducts();

}