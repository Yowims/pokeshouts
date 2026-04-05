import 'package:flutter/material.dart';
import 'package:pokeshouts/Views/Helpers/pokedex_helper.dart';

class TestPokemonsDatasource {
  List<AssetImage> loadPokemons() {
    final List<String> pokemons = PokedexHelper.pokedex.entries.map((e) => e.value['name'] as String).toList();
    final List<AssetImage> assets = pokemons.map((p) => AssetImage('assets/pokemons/$p.png')).toList();
    return assets;
  }
}
