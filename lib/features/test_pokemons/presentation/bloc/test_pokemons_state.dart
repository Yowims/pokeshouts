part of 'test_pokemons_bloc.dart';

abstract class TestPokemonsState extends Equatable {
  const TestPokemonsState();

  @override
  List<Object> get props => [];
}

class TestPokemonsInitial extends TestPokemonsState {}

class TestPokemonsLoadedState extends TestPokemonsState {
  final List<AssetImage> pokemonImages;

  const TestPokemonsLoadedState({required this.pokemonImages});

  @override
  List<Object> get props => [pokemonImages];
}
