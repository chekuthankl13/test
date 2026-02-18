import 'package:dartz/dartz.dart';
import 'package:task_collab_app/core/error/failures.dart';

abstract class Usecase<T, Params> {
  Future<Either<Failure, T>> call(Params param);
}

abstract class Usecase2<T, Params> {
  Future<T> call(Params param);
}

class NoParam {}
