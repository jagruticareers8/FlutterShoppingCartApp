import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/usecases/get_product_details_usecase.dart';
import 'product_details_event.dart';
import 'product_details_state.dart';

class ProductDetailsBloc
    extends Bloc<ProductDetailsEvent, ProductDetailsState> {

  final GetProductDetailsUseCase useCase;

  ProductDetailsBloc(this.useCase)
      : super(ProductDetailsInitial()) {

    on<LoadProductDetailsEvent>(_loadProduct);

  }

  Future<void> _loadProduct(
      LoadProductDetailsEvent event,
      Emitter<ProductDetailsState> emit,
      ) async {

    emit(ProductDetailsLoading());

    try {

      final product = await useCase(event.productId);

      emit(ProductDetailsLoaded(product));

    } catch (e) {

      emit(ProductDetailsError(e.toString()));

    }

  }
}