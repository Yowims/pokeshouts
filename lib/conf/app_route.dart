import 'package:flutter/material.dart';
import 'package:pokeshouts/Views/main_menu.dart';
import 'package:pokeshouts/conf/app_conf.dart';
import 'package:pokeshouts/features/game/presentation/pages/game_page.dart';
import 'package:pokeshouts/features/test_pokemons/presentation/pages/test_pokemon_page.dart';

class AppRoute {
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    final args = settings.arguments;

    switch (settings.name) {
      case AppConf.easyModeRoute:
        return _route(GamePage(difficulty: Difficulty.easy));
      case AppConf.mediumModeRoute:
        return _route(GamePage(difficulty: Difficulty.medium));
      case AppConf.hardModeRoute:
        return _route(GamePage(difficulty: Difficulty.hard));
      case AppConf.extremeModeRoute:
        return _route(GamePage(difficulty: Difficulty.extreme));
      case AppConf.testPokemonsRoute:
        return _route(const TestPokemonPage());
      default:
        return _route(const MainMenuPage());
    }
  }

  static Route<dynamic> _route(Widget child) => MaterialPageRoute(builder: (context) => child);
}
