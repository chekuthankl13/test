import 'package:dartz/dartz.dart';

import 'package:task_collab_app/core/error/failures.dart';
import 'package:task_collab_app/core/usecase/usecase.dart';
import 'package:task_collab_app/features/auth/domain/repositories/auth_repository.dart';

class LogoutUsecase extends Usecase<void, NoParam> {
  final AuthRepository repository;

  LogoutUsecase({required this.repository});
  @override
  Future<Either<Failure, void>> call(NoParam param) async {
    return await repository.logout();
  }
}
