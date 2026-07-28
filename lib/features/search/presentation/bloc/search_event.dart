import 'package:equatable/equatable.dart';

abstract class SearchEvent extends Equatable {

  const SearchEvent();

  @override
  List<Object?> get props => [];

}

class SearchProductsEvent extends SearchEvent {

  final String query;

  const SearchProductsEvent(this.query);

  @override
  List<Object?> get props => [query];

}