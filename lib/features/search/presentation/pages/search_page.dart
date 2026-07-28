import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../injection/injection.dart';
import '../../../home/presentation/widgets/product_card.dart';
import '../bloc/search_bloc.dart';
import '../bloc/search_event.dart';
import '../bloc/search_state.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  late final SearchBloc _searchBloc;

  final TextEditingController _controller = TextEditingController();

  @override
  void initState() {
    super.initState();
    _searchBloc = getIt<SearchBloc>();
  }

  @override
  void dispose() {
    _controller.dispose();
    _searchBloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _searchBloc,
      child: Scaffold(
        appBar: AppBar(
          title: const Text("Search Products"),
        ),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              _searchField(),
              const SizedBox(height: 16),
              Expanded(
                child: _searchResult(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _searchField() {
    return TextField(
      controller: _controller,
      textInputAction: TextInputAction.search,

      onChanged: (value) {
        setState(() {}); // Refresh suffix icon
        _searchBloc.add(
          SearchProductsEvent(value.trim()),
        );
      },

      decoration: InputDecoration(
        hintText: "Search Products",
        prefixIcon: const Icon(Icons.search),

        suffixIcon: _controller.text.isNotEmpty
            ? IconButton(
          icon: const Icon(Icons.clear),
          onPressed: () {
            _controller.clear();

            _searchBloc.add(
              const SearchProductsEvent(""),
            );

            setState(() {});
          },
        )
            : null,

        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }

  Widget _searchResult() {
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
            const SizedBox(height: 12),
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