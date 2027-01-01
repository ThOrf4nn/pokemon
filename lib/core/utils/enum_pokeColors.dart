import 'dart:ui';

import 'package:flutter/material.dart';

const Color normalColor = Color(0xFFA8A77A);
const Color fireColor = Color(0xFFEE8130);
const Color waterColor = Color(0xFF6390F0);
const Color electricColor = Color(0xFFF7D02C);
const Color grassColor = Color(0xFF7AC74C);
const Color iceColor = Color(0xFF96D9D6);
const Color fightingColor = Color(0xFFC22E28);
const Color poisonColor = Color(0xFFA33EA1);
const Color groundColor = Color(0xFFE2BF65);
const Color flyingColor = Color(0xFFA98FF3);
const Color psychicColor = Color(0xFFF95587);
const Color bugColor = Color(0xFFA6B91A);
const Color rockColor = Color(0xFFB6A136);
const Color ghostColor = Color(0xFF735797);
const Color dragonColor = Color(0xFF6F35FC);
const Color darkColor = Color(0xFF705746);
const Color steelColor = Color(0xFFB7B7CE);
const Color fairyColor = Color(0xFFD685AD);

Color getPokemonColor(List<String> types) {
  final type = types.first.toLowerCase();

  switch (type) {
    case 'normal':
      return normalColor;
    case 'fire':
      return fireColor;
    case 'water':
      return waterColor;
    case 'electric':
      return electricColor;
    case 'grass':
      return grassColor;
    case 'ice':
      return iceColor;
    case 'fighting':
      return fightingColor;
    case 'poison':
      return poisonColor;
    case 'ground':
      return groundColor;
    case 'flying':
      return flyingColor;
    case 'psychic':
      return psychicColor;
    case 'bug':
      return bugColor;
    case 'rock':
      return rockColor;
    case 'ghost':
      return ghostColor;
    case 'dragon':
      return dragonColor;
    case 'dark':
      return darkColor;
    default:
      return Colors.grey;
  }
}
