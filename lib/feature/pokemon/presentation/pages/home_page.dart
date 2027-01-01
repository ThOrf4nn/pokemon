import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:riksa/core/utils/enum_pokeColors.dart';
import 'package:riksa/feature/pokemon/presentation/provider/pokemon_provider.dart';
import 'package:riksa/feature/products/presentation/provider/providers.dart';
import 'package:riksa/service/auth_service.dart';

class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});
  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
  AuthService get authService => ref.read(authServiceProvider);
  String? get userEmail => authService.getCurrentUserEmail();
  void get signout => ref.read(signOutProvider);
  @override
  Widget build(BuildContext context) {
    final pokemon = ref.watch(pokemonProvider);
    return Scaffold(
      body: RefreshIndicator(
        onRefresh: () async {
          ref.invalidate(pokemonProvider);
          ref.read(pokemonProvider);
        },
        child: pokemon.when(
          data: (pokemon) {
            return CustomScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              slivers: [
                SliverAppBar(
                  pinned: true,
                  floating: true,
                  expandedHeight: 156,
                  elevation: 0,

                  centerTitle: false,
                  backgroundColor: Colors.deepPurple,
                  surfaceTintColor: Colors.transparent,
                  actions: [
                    Padding(
                      padding: const EdgeInsets.only(right: 12),
                      child: IconButton(
                        tooltip: 'Sign out',
                        style: IconButton.styleFrom(
                          backgroundColor: Colors.white.withAlpha(35),
                          foregroundColor: Colors.white,
                        ),
                        icon: const Icon(Iconsax.logout),
                        onPressed: () {
                          signout;
                        },
                      ),
                    ),
                  ],
                  flexibleSpace: FlexibleSpaceBar(
                    titlePadding: const EdgeInsetsDirectional.only(
                      start: 20,
                      bottom: 16,
                    ),
                    title: const Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Pokémon',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                            fontSize: 22,
                          ),
                        ),
                        SizedBox(height: 2),
                        Text(
                          'Find your favorite Pokémon',
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                    background: DecoratedBox(
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [Color(0xFF7C4DFF), Color(0xFF4527A0)],
                        ),
                      ),
                      child: const SizedBox.expand(),
                    ),
                  ),
                ),
                SliverPadding(
                  padding: const EdgeInsets.all(15),
                  sliver: SliverGrid(
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          childAspectRatio: 1.4,
                          mainAxisSpacing: 12,
                          crossAxisSpacing: 12,
                        ),
                    delegate: SliverChildBuilderDelegate((context, index) {
                      final item = pokemon[index];
                      return GestureDetector(
                        onTap: () {
                          context.push(
                            '/pokemon/${Uri.encodeComponent(item.name)}',
                            extra: item,
                          );
                        },
                        child: Card(
                          elevation: 2,
                          shadowColor: Colors.black26,
                          color: getPokemonColor(item.types),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(18),
                          ),
                          child: Stack(
                            children: [
                              Positioned(
                                right: 8,
                                bottom: 8,
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: buildProductImage(item.imageUrl),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(10.0),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      item.name,
                                      style: const TextStyle(
                                        fontSize: 16,
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: item.types.map((type) {
                                        return Padding(
                                          padding: const EdgeInsets.only(
                                            bottom: 4,
                                          ),
                                          child: Container(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 8,
                                              vertical: 4,
                                            ),
                                            decoration: BoxDecoration(
                                              color: Colors.white.withValues(
                                                alpha: 0.1,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(5),
                                            ),
                                            child: Text(
                                              type,
                                              style: const TextStyle(
                                                fontSize: 12,
                                                color: Colors.white,
                                              ),
                                            ),
                                          ),
                                        );
                                      }).toList(),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    }, childCount: pokemon.length),
                  ),
                ),
              ],
            );
          },
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (error, stackTrace) => const Center(
            child: Text('No Connection'),
          ),
        ),
      ),
    );
  }
}

Widget buildProductImage(String? imageUrl) {
  if (imageUrl == null || imageUrl.isEmpty) {
    return const Icon(Icons.image_not_supported, size: 60);
  }
  return GestureDetector(
    child: CachedNetworkImage(
      imageBuilder: (context, imageProvider) => Container(
        width: 80,
        height: 80,
        decoration: BoxDecoration(
          image: DecorationImage(image: imageProvider, fit: BoxFit.contain),
        ),
      ),
      imageUrl: imageUrl,
      // Placeholder and error widgets use the loading_animation_widget package for a better user experience
      placeholder: (context, url) =>
          LoadingAnimationWidget.twoRotatingArc(color: Colors.grey, size: 50),
      errorWidget: (context, url, error) => const Icon(Icons.error),
      width: 80,
      height: 80,
      fit: BoxFit.cover,
    ),
  );
}
