import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:pokeshouts/conf/failures.dart';
import 'package:pokeshouts/features/test_pokemons/data/datasources/test_pokemons_datasource.dart';
import 'package:pokeshouts/features/test_pokemons/domain/repositories/test_pokemons_repository.dart';

class TestPokemonsRepositoryImpl extends TestPokemonsRepository {
  final TestPokemonsDatasource testPokemonsDatasource;

  TestPokemonsRepositoryImpl({required this.testPokemonsDatasource});
  @override
  Future<Either<Failure, List<AssetImage>>> loadPokemons() async {
    try {
      final result = testPokemonsDatasource.loadPokemons();
      return Right(result);
    } catch (e) {
      return Left(LoadPokemonFailure());
    }
  }
}
