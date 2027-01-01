import 'package:riksa/feature/pokemon/domain/entities/pokemon.dart';

abstract class PokemonRepository {
  Future<List<PokemonEntity>> getPokemons();
}
