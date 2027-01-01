import 'package:dio/dio.dart';

class DioClient {
  final Dio dio;
  const DioClient(this.dio);
  DioClient.withdefaults({Dio? dio})
    : dio =
          dio ??
          Dio(
            BaseOptions(
              baseUrl:
                  'https://raw.githubusercontent.com/Biuni/PokemonGO-Pokedex/master/',
              connectTimeout: const Duration(seconds: 10),
              receiveTimeout: const Duration(seconds: 10),
            ),
          );
}
