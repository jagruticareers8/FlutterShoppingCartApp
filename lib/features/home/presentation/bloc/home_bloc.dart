import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/error/failures.dart';
import '../../domain/usecases/get_products_usecase.dart';
import 'home_event.dart';
import 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {

  final GetProductsUseCase getProductsUseCase;

  HomeBloc(this.getProductsUseCase) : super(HomeInitial()) {

    on<LoadProductsEvent>(_loadProducts);

  }

  Future<void> _loadProducts(
      LoadProductsEvent event,
      Emitter<HomeState> emit,
      ) async {

    emit(HomeLoading());

    try {

      final products = await getProductsUseCase();

      emit(HomeLoaded(products));

    } catch (e) {

      if (e is Failure) {
        emit(HomeError(e));
      } else {
        emit(
          const HomeError(
            UnknownFailure(),
          ),
        );
      }
    }

  }

}