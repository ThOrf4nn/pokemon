import 'package:riksa/feature/pokemon/domain/entities/pokemon.dart';

class PokemonModel extends PokemonEntity {
  PokemonModel({
    required super.name,
    required super.imageUrl,
    required super.types, required super.num,
  });

  factory PokemonModel.fromJson(Map<String, dynamic> json) {
    final dynamic name = json['name'];
    final dynamic imageUrl = json['img'];
    final dynamic types = json['type'];
    final dynamic number = json['num'];

    final parsedName = name?.toString() ?? '';
    final parsedImageUrl = imageUrl?.toString() ?? '';
    final parsedNumber = number?.toString() ?? '';

    if (parsedName.isEmpty) {
      throw const FormatException('Pokemon name is invalid');
    }

    if (parsedImageUrl.isEmpty) {
      throw const FormatException('Pokemon image is invalid');
    }
    if (parsedNumber.isEmpty) {
      throw const FormatException('Pokemon number is invalid');
    }
    final parsedTypes = switch (types) {
      null => <String>[],
      String value => [value],
      List items => items.map((type) => type.toString()).toList(),
      _ => <String>[],
    };

    return PokemonModel(
      name: parsedName,
      imageUrl: parsedImageUrl,
      types: parsedTypes, 
      num: parsedNumber,
    );
  }
}
