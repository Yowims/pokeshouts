part of 'test_pokemons_bloc.dart';

abstract class TestPokemonsEvent extends Equatable {
  const TestPokemonsEvent();

  @override
  List<Object> get props => [];
}

class TestPokemonsLoadEvent extends TestPokemonsEvent {}

class TestPokemonsSearchEvent extends TestPokemonsEvent {
  final String value;

  const TestPokemonsSearchEvent({required this.value});

  @override
  List<Object> get props => [value];
}
