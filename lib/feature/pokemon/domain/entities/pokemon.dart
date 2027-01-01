class PokemonEntity {
  final String name;
  final String num;
  final String imageUrl;
  final List<String> types;

  PokemonEntity({
    required this.name,
    required this.imageUrl,
    required this.types, 
    required this.num,
  });
}
