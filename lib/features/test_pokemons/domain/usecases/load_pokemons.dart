import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:pokeshouts/Models/pokemon.dart';
import 'package:pokeshouts/conf/failures.dart';
import 'package:pokeshouts/conf/usecase.dart';
import 'package:pokeshouts/features/test_pokemons/domain/repositories/test_pokemons_repository.dart';

class LoadPokemons extends UseCase<List<Pokemon>, LoadPokemonParams> {
  final TestPokemonsRepository testPokemonsRepository;

  LoadPokemons({required this.testPokemonsRepository});
  @override
  Future<Either<Failure, List<Pokemon>>> call([LoadPokemonParams? params]) async {
    final result = await testPokemonsRepository.loadPokemons();
    return result;
  }
}

class LoadPokemonParams extends Equatable {
  @override
  List<Object?> get props => [];
}
