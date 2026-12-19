import 'package:dartz/dartz.dart';
import 'package:pokeshouts/conf/failures.dart';

abstract class UseCase<T, E> {
  Future<Either<Failure, T>> call(E params);
}
