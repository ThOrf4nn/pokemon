import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riksa/core/network/dio_clients.dart';
import 'package:riksa/feature/pokemon/data/datasource/pokemon_remotedatasrc.dart';
import 'package:riksa/feature/pokemon/data/repository/pokemon_remotedatasrc_impl.dart';
import 'package:riksa/feature/pokemon/domain/entities/pokemon.dart';
import 'package:riksa/feature/pokemon/domain/repository/pokemon_repository.dart';
import 'package:riksa/feature/pokemon/domain/usecase/get_pokemon_usecase.dart';

final dioProvider = Provider<DioClient>((ref) {
  return DioClient.withdefaults();
});

final pokemonRemoteDataSourceProvider = Provider<PokemonRemoteDataSource>((
  ref,
) {
  final dioClient = ref.read(dioProvider);
  return PokemonRemoteDataSourceImpl(dioClient: dioClient);
});
final pokemonRepositoryProvider = Provider<PokemonRepository>((ref) {
  final remoteDataSource = ref.read(pokemonRemoteDataSourceProvider);
  return PokemonRepositoryImpl(remoteDataSource: remoteDataSource);
});

final getPokemonProvider = Provider<GetPokemonUseCase>((ref) {
  final repository = ref.read(pokemonRepositoryProvider);
  return GetPokemonUseCase(repository);
});

final pokemonProvider = FutureProvider<List<PokemonEntity>>((ref) async {
  final getPokemons = ref.read(getPokemonProvider);
  return await getPokemons();
});
