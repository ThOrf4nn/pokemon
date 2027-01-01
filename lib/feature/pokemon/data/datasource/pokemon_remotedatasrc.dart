import 'dart:convert';

import 'package:riksa/core/network/dio_clients.dart';
import 'package:riksa/feature/pokemon/data/model/pokemon_model.dart';

abstract class PokemonRemoteDataSource {
  Future<List<PokemonModel>> getPokemons();
}

class PokemonRemoteDataSourceImpl implements PokemonRemoteDataSource {
  final DioClient dioClient;
  PokemonRemoteDataSourceImpl({required this.dioClient});

  @override
  Future<List<PokemonModel>> getPokemons() async {
    try {
      final response = await dioClient.dio.get('pokedex.json');

      if (response.statusCode != 200) {
        throw Exception('Failed to load pokemons');
      }
      final decodedData = response.data is String
          ? jsonDecode(response.data as String)
          : response.data;

      if (decodedData is! Map) {
        throw const FormatException('Pokemon response is not a valid object');
      }

      final pokemonData = decodedData['pokemon'];
      if (pokemonData is! List) {
        throw const FormatException('Pokemon list is missing');
      }

      return pokemonData.map((item) {
        if (item is! Map) {
          throw const FormatException('Pokemon item is not a valid object');
        }

        return PokemonModel.fromJson(Map<String, dynamic>.from(item));
      }).toList();
    } catch (e) {
      rethrow;
    }
  }
}
