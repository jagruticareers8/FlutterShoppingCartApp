import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/widgets/error_widget.dart';
import '../../../../core/widgets/loading_widget.dart';
import '../../../../injection/injection.dart';
import '../bloc/home_bloc.dart';
import '../bloc/home_event.dart';
import '../bloc/home_state.dart';
import '../widgets/product_card.dart';

class HomePage extends StatelessWidget {

  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {

    return BlocProvider(

      create: (_) => getIt<HomeBloc>()
        ..add(const LoadProductsEvent()),

      child: Scaffold(

        appBar: AppBar(

          title: const Text("Shopping App"),

          actions: [

            IconButton(

              icon: const Icon(Icons.search),

              onPressed: () {

                context.push("/search");

              },

            ),

          ],

        ),

        body: BlocBuilder<HomeBloc, HomeState>(

          builder: (context, state) {

            if (state is HomeLoading) {

              return const LoadingWidget();

            }

            if (state is HomeError) {

              return AppErrorWidget(
                message: state.failure.message,
              );

            }

            if (state is HomeLoaded) {

              return ListView.builder(

                itemCount: state.products.length,

                itemBuilder: (_, index) {

                  final product = state.products[index];

                  return ProductCard(

                    product: product,

                    onTap: () {

                      // Product Details Navigation
                      context.push(
                        "/details/${product.id}",
                      );

                    },

                  );

                },

              );

            }

            return const SizedBox();

          },

        ),

      ),

    );

  }

}