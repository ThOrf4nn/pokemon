import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:riksa/core/utils/enum_pokeColors.dart';
import 'package:riksa/feature/pokemon/domain/entities/pokemon.dart';

// Shared corner radius so the SliverAppBar's bottom curve and the
// white content card's top curve line up perfectly at the overlap.
const double kCornerRadius = 30.0;

class DetailPage extends StatelessWidget {
  final PokemonEntity pokemon;

  const DetailPage({required this.pokemon, super.key});

  @override
  Widget build(BuildContext context) {
    final backgroundColor = pokemon.types.isEmpty
        ? Colors.grey
        : getPokemonColor(pokemon.types);

    return Scaffold(
      backgroundColor: Colors.white,
      body: LayoutBuilder(
        builder: (context, viewport) {
          final heroHeight = (viewport.maxWidth * 0.9).clamp(320.0, 430.0);
          return CustomScrollView(
            physics: const BouncingScrollPhysics(),
            slivers: [
              SliverAppBar(
                expandedHeight: heroHeight,
                pinned: true,
                elevation: 0,
                backgroundColor: backgroundColor,
                foregroundColor: Colors.white,
                surfaceTintColor: Colors.transparent,
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(kCornerRadius),
                    bottomRight: Radius.circular(kCornerRadius),
                  ),
                ),

                leading: IconButton(
                  tooltip: 'Back',
                  icon: const Icon(Icons.arrow_back),
                  onPressed: () => context.pop(),
                ),
                flexibleSpace: FlexibleSpaceBar(
                  
                  titlePadding: const EdgeInsetsDirectional.only(
                    start: 56,
                    bottom: 16,
                    end: 56,
                  ),
                  background: ClipRRect(
                    borderRadius: const BorderRadius.only(
                      bottomLeft: Radius.circular(kCornerRadius),
                      bottomRight: Radius.circular(kCornerRadius),
                    ),
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        final imageSize = (constraints.maxWidth * 0.68).clamp(
                          180.0,
                          310.0,
                        );
                        return Stack(
                          fit: StackFit.expand,
                          children: [
                            DecoratedBox(
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                  colors: [
                                    backgroundColor,
                                    Color.lerp(
                                      backgroundColor,
                                      Colors.black,
                                      0.2,
                                    )!,
                                  ],
                                ),
                              ),
                            ),
                            Positioned(
                              top: 92,
                              left: 16,
                              right: 16,
                              child: Row(
                                children: [
                                  Text(
                                    pokemon.name,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 24,
                                      fontWeight: FontWeight.w800,
                                      shadows: [
                                        Shadow(
                                          color: Colors.black45,
                                          blurRadius: 6,
                                          offset: Offset(0, 2),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const Spacer(),
                                  Text(
                                    '#${pokemon.num}',
                                    style: const TextStyle(
                                      color: Colors.white70,
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                      
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Positioned(
                              bottom: -constraints.maxWidth * 0.08,
                              right: -constraints.maxWidth * 0.05,
                              child: Image.asset(
                                'assets/images/pokeball.png',
                                width: constraints.maxWidth * 0.52,
                                height: constraints.maxWidth * 0.52,
                                color: Colors.white.withValues(alpha: 0.2),
                              ),
                            ),
                            Positioned(
                              bottom: -imageSize * 0.14,
                              left: 0,
                              right: 0,
                              child: Center(
                                child: Padding(
                                  padding: const EdgeInsets.only(
                                    top: 20,
                                    bottom: 20,
                                  ),
                                  child: Hero(
                                    tag: pokemon.imageUrl,
                                    child: SizedBox(
                                      width: imageSize,
                                      height: imageSize,
                                      child: CachedNetworkImage(
                                        imageUrl: pokemon.imageUrl,
                                        fit: BoxFit.contain,
                                        placeholder: (context, url) =>
                                            const SizedBox(
                                              width: 80,
                                              height: 80,
                                              child: CircularProgressIndicator(
                                                color: Colors.white,
                                                strokeWidth: 3,
                                              ),
                                            ),
                                        errorWidget: (context, url, error) =>
                                            const Icon(
                                              Icons
                                                  .image_not_supported_outlined,
                                              size: 72,
                                              color: Colors.white70,
                                            ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: Transform.translate(
                  offset: const Offset(0, -kCornerRadius),
                  child: Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 720),
                      child: Container(
                        clipBehavior: Clip.antiAlias,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: const BorderRadius.only(
                            topLeft: Radius.circular(kCornerRadius),
                            topRight: Radius.circular(kCornerRadius),
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.05),
                              blurRadius: 10,
                              offset: const Offset(0, -5),
                            ),
                          ],
                        ),
                        padding: EdgeInsets.fromLTRB(
                          viewport.maxWidth < 400 ? 20 : 28,
                          42,
                          viewport.maxWidth < 400 ? 20 : 28,
                          40,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              pokemon.name,
                              style: const TextStyle(
                                color: Color(0xFF202124),
                                fontSize: 30,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Pokémon details',
                              style: TextStyle(
                                color: Colors.grey.shade600,
                                fontSize: 15,
                              ),
                            ),
                            const SizedBox(height: 28),
                            const Text(
                              'Types',
                              style: TextStyle(
                                color: Color(0xFF202124),
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 12),
                            Wrap(
                              spacing: 10,
                              runSpacing: 10,
                              children: pokemon.types.isEmpty
                                  ? [
                                      _TypeChip(
                                        label: 'Unknown',
                                        color: Colors.grey.shade400,
                                      ),
                                    ]
                                  : pokemon.types
                                        .map(
                                          (type) => _TypeChip(
                                            label: type,
                                            color: backgroundColor,
                                          ),
                                        )
                                        .toList(),
                            ),
                            const SizedBox(height: 28),
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.all(18),
                              decoration: BoxDecoration(
                                color: backgroundColor.withAlpha(24),
                                borderRadius: BorderRadius.circular(18),
                              ),
                              child: Row(
                                children: [
                                  Icon(
                                    Icons.catching_pokemon,
                                    color: backgroundColor,
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Text(
                                      'Explore the unique traits of ${pokemon.name}.',
                                      style: TextStyle(
                                        color: Colors.grey.shade800,
                                        fontSize: 15,
                                        height: 1.4,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _TypeChip extends StatelessWidget {
  final String label;
  final Color color;

  const _TypeChip({required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Chip(
      label: Text(
        label,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w600,
        ),
      ),
      backgroundColor: color,
      side: BorderSide.none,
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
    );
  }
}
