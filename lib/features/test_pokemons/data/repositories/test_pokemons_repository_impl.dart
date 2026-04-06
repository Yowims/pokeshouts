import 'package:dartz/dartz.dart';
import 'package:pokeshouts/Models/pokemon.dart';
import 'package:pokeshouts/conf/failures.dart';
import 'package:pokeshouts/features/test_pokemons/data/datasources/test_pokemons_datasource.dart';
import 'package:pokeshouts/features/test_pokemons/domain/repositories/test_pokemons_repository.dart';

class TestPokemonsRepositoryImpl extends TestPokemonsRepository {
  final TestPokemonsDatasource testPokemonsDatasource;

  TestPokemonsRepositoryImpl({required this.testPokemonsDatasource});
  @override
  Future<Either<Failure, List<Pokemon>>> loadPokemons() async {
    try {
      final result = await testPokemonsDatasource.loadPokemons();
      return Right(result);
    } catch (e) {
      return Left(LoadPokemonFailure());
    }
  }
}
