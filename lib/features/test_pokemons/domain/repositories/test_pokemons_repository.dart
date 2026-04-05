import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:pokeshouts/conf/failures.dart';

abstract class TestPokemonsRepository {
  Future<Either<Failure, List<AssetImage>>> loadPokemons();
}
