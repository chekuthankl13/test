import 'package:dartz/dartz.dart';
import 'package:task_collab_app/core/error/failures.dart';
import 'package:task_collab_app/core/usecase/usecase.dart';
import 'package:task_collab_app/features/auth/domain/entities/user_entity.dart';
import 'package:task_collab_app/features/auth/domain/repositories/auth_repository.dart';

class GetCurrentUserUsecase extends Usecase<UserEntity?, NoParam> {
  final AuthRepository repository;

  GetCurrentUserUsecase({required this.repository});
  @override
  Future<Either<Failure, UserEntity?>> call(NoParam param) async {
    return await repository.getCurrentUser();
  }
}
