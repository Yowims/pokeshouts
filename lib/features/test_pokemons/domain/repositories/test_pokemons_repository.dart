import 'package:dartz/dartz.dart';
import 'package:pokeshouts/Models/pokemon.dart';
import 'package:pokeshouts/conf/failures.dart';

abstract class TestPokemonsRepository {
  Future<Either<Failure, List<Pokemon>>> loadPokemons();
}
