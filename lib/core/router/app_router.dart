import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../features/home/presentation/pages/home_page.dart';
import '../../features/product_details/presentation/pages/product_details_page.dart';
import '../../features/search/presentation/bloc/search_bloc.dart';
import '../../features/search/presentation/pages/search_page.dart';
import '../../injection/injection.dart';


class AppRouter {
  AppRouter._();

  static final router = GoRouter(
    initialLocation: "/",

    routes: [

      GoRoute(
        path: "/",
        builder: (context, state) => const HomePage(),
      ),
      GoRoute(

        path: "/details/:id",

        builder: (context, state) {

          final id =
          int.parse(state.pathParameters["id"]!);

          return ProductDetailsPage(
            productId: id,
          );

        },

      ),
      GoRoute(
        path: "/search",
        builder: (context, state) {

          return BlocProvider<SearchBloc>(
            create: (_) => getIt<SearchBloc>(),
            child: const SearchPage(),
          );

        },
      ),

    ],
  );


}