import 'package:riksa/feature/pokemon/data/datasource/pokemon_remotedatasrc.dart';
import 'package:riksa/feature/pokemon/domain/entities/pokemon.dart';
import 'package:riksa/feature/pokemon/domain/repository/pokemon_repository.dart';

class PokemonRepositoryImpl implements PokemonRepository {
  final PokemonRemoteDataSource remoteDataSource;

  PokemonRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<PokemonEntity>> getPokemons() async {
    return await remoteDataSource.getPokemons();
  }
}
