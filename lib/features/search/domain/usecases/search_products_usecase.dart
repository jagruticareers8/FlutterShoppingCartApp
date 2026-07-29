import '../../../../core/database/database.dart';
import '../../../home/domain/entities/product.dart';
import '../repository/search_repository.dart';

class SearchProductsUseCase {

  final SearchRepository repository;

  SearchProductsUseCase(this.repository);

  // Future<List<Product>> call(String query) {
  //   return repository.searchProducts(query);
  // }
}