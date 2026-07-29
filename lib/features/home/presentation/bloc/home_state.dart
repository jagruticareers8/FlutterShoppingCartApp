import 'package:equatable/equatable.dart';

import '../../../../core/error/failures.dart';
import '../../domain/entities/product.dart';


abstract class HomeState extends Equatable {
  const HomeState();

  @override
  List<Object?> get props => [];
}

class HomeInitial extends HomeState {}

class HomeLoading extends HomeState {}

class HomeLoaded extends HomeState {

  final List<Product> products;

  const HomeLoaded(this.products);

  @override
  List<Object?> get props => [products];

}

class HomeError extends HomeState {

  final Failure failure;

  const HomeError(this.failure);

}