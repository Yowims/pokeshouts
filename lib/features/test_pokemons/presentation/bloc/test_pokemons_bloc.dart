import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:pokeshouts/Models/pokemon.dart';
import 'package:pokeshouts/Views/Helpers/pokedex_helper.dart';
import 'package:pokeshouts/features/test_pokemons/domain/usecases/load_pokemons.dart';

part 'test_pokemons_event.dart';
part 'test_pokemons_state.dart';

class TestPokemonsBloc extends Bloc<TestPokemonsEvent, TestPokemonsState> {
  TestPokemonsBloc({required this.loadPokemons}) : super(TestPokemonsInitial()) {
    on<TestPokemonsLoadEvent>((event, emit) async {
      final result = await loadPokemons();

      result.fold(
        (failure) {
          //
        },
        (pkmnAssets) {
          pokemonAssets = pkmnAssets;
          emit(TestPokemonsLoadedState(pokemonImages: pokemonAssets));
        },
      );
    });

    on<TestPokemonsSearchEvent>((event, emit) {
      if (event.value != "") {
        final List<String> candidates = PokedexHelper.pokedex.entries.where((x) => x.key.toString().contains(event.value) || (x.value['name'] as String).toLowerCase().contains(event.value)).map((xx) => xx.value['name'] as String).toList();
        emit(TestPokemonsLoadedState(pokemonImages: pokemonAssets.where((pkmn) => candidates.any((name) => pkmn.name.contains(name))).toList()));
      } else {
        emit(TestPokemonsLoadedState(pokemonImages: pokemonAssets));
      }
    });
  }

  final LoadPokemons loadPokemons;
  List<Pokemon> pokemonAssets = [];
}
