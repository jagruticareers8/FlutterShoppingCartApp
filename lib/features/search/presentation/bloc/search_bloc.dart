import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/usecases/search_products_usecase.dart';
import 'search_event.dart';
import 'search_state.dart';

class SearchBloc extends Bloc<SearchEvent, SearchState> {

  final SearchProductsUseCase useCase;

  SearchBloc(this.useCase) : super(SearchInitial()) {

    on<SearchProductsEvent>(_searchProducts);

  }

  Future<void> _searchProducts(
      SearchProductsEvent event,
      Emitter<SearchState> emit,
      ) async {

    emit(SearchLoading());

    try {

      // final products = await useCase(event.query);

      // emit(SearchLoaded(products));

    } catch (e) {

      emit(SearchError(e.toString()));

    }

  }

}