import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/widgets/error_widget.dart';
import '../../../../core/widgets/loading_widget.dart';
import '../../../../injection/injection.dart';
import '../bloc/product_details_bloc.dart';
import '../bloc/product_details_event.dart';
import '../bloc/product_details_state.dart';

class ProductDetailsPage extends StatelessWidget {

  final int productId;

  const ProductDetailsPage({
    super.key,
    required this.productId,
  });

  @override
  Widget build(BuildContext context) {

    return BlocProvider(

      create: (_) => getIt<ProductDetailsBloc>()
        ..add(
          LoadProductDetailsEvent(productId),
        ),

      child: Scaffold(

        appBar: AppBar(
          title: const Text("Product Details"),
        ),

        body: BlocBuilder<
            ProductDetailsBloc,
            ProductDetailsState>(

          builder: (context, state) {

            if (state is ProductDetailsLoading) {
              return const LoadingWidget();
            }

            if (state is ProductDetailsError) {
              return AppErrorWidget(
                message: state.message,
              );
            }

            if (state is ProductDetailsLoaded) {

              final product = state.product;

              return SingleChildScrollView(

                child: Padding(

                  padding: const EdgeInsets.all(16),

                  child: Column(

                    crossAxisAlignment:
                    CrossAxisAlignment.start,

                    children: [

                      CachedNetworkImage(

                        imageUrl: product.thumbnail,

                        width: double.infinity,

                        height: 250,

                        fit: BoxFit.cover,

                      ),

                      const SizedBox(height: 20),

                      Text(

                        product.title,

                        style: const TextStyle(

                          fontSize: 24,

                          fontWeight:
                          FontWeight.bold,

                        ),

                      ),

                      const SizedBox(height: 12),

                      Text(

                        "₹${product.price}",

                        style: const TextStyle(

                          color: Colors.green,

                          fontSize: 22,

                          fontWeight:
                          FontWeight.bold,

                        ),

                      ),

                      const SizedBox(height: 12),

                      Text(
                        "⭐ ${product.rating}",
                      ),

                      const SizedBox(height: 12),

                      Text(
                        "Brand: ${product.brand ?? "N/A"}",
                      ),

                      const SizedBox(height: 12),

                      Text(
                        "Category: ${product.category}",
                      ),

                      const SizedBox(height: 20),

                      const Text(

                        "Description",

                        style: TextStyle(

                          fontWeight:
                          FontWeight.bold,

                          fontSize: 18,

                        ),

                      ),

                      const SizedBox(height: 8),

                      Text(product.description),

                    ],

                  ),

                ),

              );

            }

            return const SizedBox();

          },

        ),

      ),

    );

  }

}