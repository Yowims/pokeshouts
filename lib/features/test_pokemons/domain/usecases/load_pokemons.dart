import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:pokeshouts/conf/failures.dart';
import 'package:pokeshouts/conf/usecase.dart';
import 'package:pokeshouts/features/test_pokemons/domain/repositories/test_pokemons_repository.dart';

class LoadPokemons extends UseCase<List<AssetImage>, LoadPokemonParams> {
  final TestPokemonsRepository testPokemonsRepository;

  LoadPokemons({required this.testPokemonsRepository});
  @override
  Future<Either<Failure, List<AssetImage>>> call([LoadPokemonParams? params]) async {
    final result = await testPokemonsRepository.loadPokemons();
    return result;
  }
}

class LoadPokemonParams extends Equatable {
  @override
  List<Object?> get props => [];
}
