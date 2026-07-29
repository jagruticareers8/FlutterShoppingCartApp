import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../home/presentation/widgets/product_card.dart';
import '../bloc/search_bloc.dart';
import '../bloc/search_event.dart';
import '../bloc/search_state.dart';

class SearchPage extends StatelessWidget {

  const SearchPage({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(

        title: const Text("Search Products"),

      ),

      body: const _SearchBody(),

    );

  }

}
class _SearchBody extends StatelessWidget {

  const _SearchBody();

  @override
  Widget build(BuildContext context) {

    return Padding(

      padding: const EdgeInsets.all(16),

      child: Column(

        children: const [

          SearchTextField(),

          SizedBox(height: 16),

          Expanded(

            child: SearchResult(),

          )

        ],

      ),

    );

  }

}
class SearchTextField extends StatelessWidget {

  const SearchTextField({super.key});

  @override
  Widget build(BuildContext context) {

    return TextField(

      decoration: InputDecoration(

        hintText: "Search Products",

        prefixIcon: const Icon(Icons.search),

        border: OutlineInputBorder(

          borderRadius: BorderRadius.circular(15),

        ),

      ),

      onChanged: (value) {

        context.read<SearchBloc>().add(

          SearchProductsEvent(

            value.trim(),

          ),

        );

      },

    );

  }

}

class SearchResult extends StatelessWidget {

  const SearchResult({super.key});

  @override
  Widget build(BuildContext context) {

    return BlocConsumer<SearchBloc, SearchState>(

      listener: (context, state) {

        if (state is SearchError) {

          ScaffoldMessenger.of(context).showSnackBar(

            SnackBar(

              content: Text(state.message),

            ),

          );

        }

      },

      builder: (context, state) {

        if (state is SearchInitial) {

          return const Center(

            child: Text(

              "Start typing to search",

            ),

          );

        }

        if (state is SearchLoading) {

          return const Center(

            child: CircularProgressIndicator(),

          );

        }

        if (state is SearchLoaded) {

          if (state.products.isEmpty) {

            return const Center(

              child: Text("No Products Found"),

            );

          }

          return ListView.separated(

            itemCount: state.products.length,

            separatorBuilder: (_, __) =>
            const SizedBox(height: 10),

            itemBuilder: (_, index) {

              final product = state.products[index];

              return ProductCard(

                product: product,

                onTap: () {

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

    );

  }

}