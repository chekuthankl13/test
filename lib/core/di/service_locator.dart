import 'package:get_it/get_it.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:task_collab_app/features/auth/domain/usecases/get_current_user_usecase.dart';
import 'package:task_collab_app/features/auth/domain/usecases/islogged_usecase.dart';
import 'package:task_collab_app/features/auth/domain/usecases/login_usecase.dart';
import 'package:task_collab_app/features/auth/domain/usecases/logout_usecase.dart';
import 'package:task_collab_app/features/auth/domain/usecases/reg_usecase.dart';
import 'package:task_collab_app/features/tasks/logic/string_cubit.dart';
import '../constants/app_constants.dart';

import '../../features/auth/data/datasource/auth_local_datasource.dart';
import '../../features/projects/data/datasource/project_local_datasource.dart';
import '../../features/tasks/data/datasource/task_local_datasource.dart';

import '../../features/auth/data/repository/auth_repository_impl.dart';
import '../../features/auth/domain/repositories/auth_repository.dart';
import '../../features/projects/data/repository/project_repository_impl.dart';
import '../../features/projects/domain/repositories/project_repository.dart';
import '../../features/tasks/data/repository/task_repository_impl.dart';
import '../../features/tasks/domain/repositories/task_repository.dart';

import '../../features/auth/logic/auth_cubit.dart';
import '../../features/projects/logic/project_cubit.dart';
import '../../features/tasks/logic/task_board_cubit.dart';
import '../../features/tasks/logic/task_detail_cubit.dart';

final sl = GetIt.instance;

Future<void> initializeDependencies() async {
  await Hive.initFlutter();

  final usersBox = await Hive.openBox(AppConstants.usersBox);
  final projectsBox = await Hive.openBox(AppConstants.projectsBox);
  final tasksBox = await Hive.openBox(AppConstants.tasksBox);
  final commentsBox = await Hive.openBox(AppConstants.commentsBox);
  final sessionBox = await Hive.openBox(AppConstants.sessionBox);

  sl.registerLazySingleton<AuthLocalDataSource>(
    () => AuthLocalDataSourceImpl(usersBox: usersBox, sessionBox: sessionBox),
  );

  sl.registerLazySingleton(() => LoginUsecase(repository: sl()));
  sl.registerLazySingleton(() => GetCurrentUserUsecase(repository: sl()));
  sl.registerLazySingleton(() => IsloggedUsecase(repository: sl()));
  sl.registerLazySingleton(() => RegUsecase(repository: sl()));
  sl.registerLazySingleton(() => LogoutUsecase(repository: sl()));




  sl.registerLazySingleton<ProjectLocalDataSource>(
    () => ProjectLocalDataSourceImpl(projectsBox: projectsBox),
  );

  sl.registerLazySingleton<TaskLocalDataSource>(
    () => TaskLocalDataSourceImpl(tasksBox: tasksBox, commentsBox: commentsBox),
  );

  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(sl<AuthLocalDataSource>()),
  );

  sl.registerLazySingleton<ProjectRepository>(
    () => ProjectRepositoryImpl(sl<ProjectLocalDataSource>()),
  );

  sl.registerLazySingleton<TaskRepository>(
    () => TaskRepositoryImpl(sl<TaskLocalDataSource>()),
  );

  sl.registerLazySingleton<AuthCubit>(() => AuthCubit(sl(),sl(),sl(),sl(),sl()

  
  ));

  sl.registerLazySingleton<ProjectCubit>(
    () => ProjectCubit(sl<ProjectRepository>(), sl<TaskRepository>()),
  );

  sl.registerLazySingleton<TaskBoardCubit>(
    () => TaskBoardCubit(sl<TaskRepository>()),
  );

  sl.registerFactory<TaskDetailCubit>(
    () => TaskDetailCubit(sl<TaskRepository>()),
  );

  sl.registerLazySingleton
  (() => StatusCubit());
  sl.registerLazySingleton(() => PriorCubit());
}
