import 'package:dartz/dartz.dart';
import 'package:task_collab_app/core/error/failures.dart';
import 'package:task_collab_app/core/usecase/usecase.dart';
import 'package:task_collab_app/features/auth/domain/entities/auth_param.dart';
import 'package:task_collab_app/features/auth/domain/entities/user_entity.dart';
import 'package:task_collab_app/features/auth/domain/repositories/auth_repository.dart';

class LoginUsecase extends Usecase<UserEntity, LoginParam> {
  final AuthRepository repository;

  LoginUsecase({required this.repository});

  @override
  Future<Either<Failure, UserEntity>> call(LoginParam param) async {
    return await repository.login(param.email, param.password);
  }
}
