import 'package:task_collab_app/core/usecase/usecase.dart';
import 'package:task_collab_app/features/auth/domain/repositories/auth_repository.dart';

class IsloggedUsecase extends Usecase2<bool, NoParam> {
  final AuthRepository repository;

  IsloggedUsecase({required this.repository});
  @override
  Future<bool> call(NoParam param) {
    return repository.isLoggedIn();
  }
}
