import 'package:riksa/feature/pokemon/domain/entities/pokemon.dart';
import 'package:riksa/feature/pokemon/domain/repository/pokemon_repository.dart';

class GetPokemonUseCase {
  final PokemonRepository repository;

  GetPokemonUseCase(this.repository);

  Future<List<PokemonEntity>> call() async {
    return await repository.getPokemons();
  }
}
