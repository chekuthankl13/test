import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task_collab_app/core/usecase/usecase.dart';
import 'package:task_collab_app/features/auth/domain/entities/auth_param.dart';
import 'package:task_collab_app/features/auth/domain/usecases/get_current_user_usecase.dart';
import 'package:task_collab_app/features/auth/domain/usecases/islogged_usecase.dart';
import 'package:task_collab_app/features/auth/domain/usecases/login_usecase.dart';
import 'package:task_collab_app/features/auth/domain/usecases/logout_usecase.dart';
import 'package:task_collab_app/features/auth/domain/usecases/reg_usecase.dart';
import 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final LoginUsecase loginUsecase;
  final LogoutUsecase logoutUsecase;
  final RegUsecase regUsecase;
  final IsloggedUsecase isloggedUsecase;
  final GetCurrentUserUsecase getCurrentUserUsecase;

  AuthCubit(
    this.loginUsecase,
    this.logoutUsecase,
    this.regUsecase,
    this.isloggedUsecase,
    this.getCurrentUserUsecase,
  ) : super(const AuthState.initial());

  Future<void> checkAuth() async {
    emit(const AuthState.loading());
    final isLoggedIn = await isloggedUsecase(NoParam());
    if (isLoggedIn) {
      final result = await getCurrentUserUsecase(NoParam());
      result.fold((failure) => emit(const AuthState.unauthenticated()), (user) {
        if (user != null) {
          emit(AuthState.authenticated(user));
        } else {
          emit(const AuthState.unauthenticated());
        }
      });
    } else {
      emit(const AuthState.unauthenticated());
    }
  }

  Future<void> login(String email, String password) async {
    emit(const AuthState.loading());
    final result = await loginUsecase(
      LoginParam(email: email, password: password),
    );
    result.fold(
      (failure) => emit(AuthState.error(failure.message)),
      (user) => emit(AuthState.authenticated(user)),
    );
  }

  Future<void> register(String name, String email, String password) async {
    emit(const AuthState.loading());
    final result = await regUsecase(
      RegParam(email: email, name: name, password: password),
    );
    result.fold(
      (failure) => emit(AuthState.error(failure.message)),
      (user) => emit(AuthState.authenticated(user)),
    );
  }

  Future<void> logout() async {
    emit(const AuthState.loading());
    await logoutUsecase(NoParam());
    emit(const AuthState.unauthenticated());
  }
}
