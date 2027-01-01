import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:riksa/feature/pokemon/domain/entities/pokemon.dart';
import 'package:riksa/feature/pokemon/presentation/pages/check_auth.dart';
import 'package:riksa/feature/pokemon/presentation/pages/detail_page.dart';
import 'package:riksa/feature/pokemon/presentation/pages/home_page.dart';
import 'package:riksa/feature/pokemon/presentation/pages/sign_in.dart';

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(path: '/', builder: (context, state) => const CheckAuth()),
      GoRoute(path: '/login', builder: (context, state) => const SignInPage()),
      GoRoute(path: '/home', builder: (context, state) => const HomePage()),
      GoRoute(
        name: 'pokemon-detail',
        path: '/pokemon/:name',
        builder: (context, state) {
          final pokemon = state.extra;
          if (pokemon is! PokemonEntity) {
            return const Scaffold(
              body: Center(child: Text('Pokemon details are unavailable')),
            );
          }

          return DetailPage(pokemon: pokemon);
        },
      ),
    ],
  );
});
