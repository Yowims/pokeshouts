import 'package:get_it/get_it.dart';
import 'package:pokeshouts/features/game/presentation/bloc/game_bloc.dart';
import 'package:pokeshouts/features/test_pokemons/data/datasources/test_pokemons_datasource.dart';
import 'package:pokeshouts/features/test_pokemons/data/repositories/test_pokemons_repository_impl.dart';
import 'package:pokeshouts/features/test_pokemons/domain/repositories/test_pokemons_repository.dart';
import 'package:pokeshouts/features/test_pokemons/domain/usecases/load_pokemons.dart';
import 'package:pokeshouts/features/test_pokemons/presentation/bloc/test_pokemons_bloc.dart';

final sl = GetIt.instance;

class InjectionContainer {
  static void init() {
    addTestPokemon();
    addGame();
  }

  static void addTestPokemon() {
    sl
      ..registerFactory<TestPokemonsBloc>(() => TestPokemonsBloc(loadPokemons: sl()))
      ..registerLazySingleton<TestPokemonsRepository>(() => TestPokemonsRepositoryImpl(testPokemonsDatasource: sl()))
      ..registerLazySingleton<LoadPokemons>(() => LoadPokemons(testPokemonsRepository: sl()))
      ..registerLazySingleton(TestPokemonsDatasource.new);
  }

  static void addGame() {
    sl.registerFactory<GameBloc>(() => GameBloc());
  }
}
