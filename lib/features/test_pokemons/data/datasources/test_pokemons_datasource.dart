import 'package:pokeshouts/Controllers/api_controller.dart';
import 'package:pokeshouts/Models/pokemon.dart';
import 'package:pokeshouts/Views/Helpers/pokedex_helper.dart';
import 'package:pokeshouts/conf/app_conf.dart';

class TestPokemonsDatasource {
  Future<List<Pokemon>> loadPokemons() async {
    final ApiController apiController = ApiController();
    final List<MapEntry<int, dynamic>> pokemons = PokedexHelper.pokedex.entries.toList();
    final List<Pokemon> pkmns = [];
    for (final p in pokemons) {
      final Pokemon pkmn = await apiController.getPokemonInfosAsync(p.key, Difficulty.easy);
      pkmns.add(pkmn);
    }
    return pkmns;
  }
}
