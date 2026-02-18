import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task_collab_app/features/tasks/logic/string_cubit.dart';
import 'core/di/service_locator.dart';
import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';
import 'features/auth/logic/auth_cubit.dart';
import 'features/projects/logic/project_cubit.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
    ),
  );

  await initializeDependencies();

  runApp(const TaskCollabApp());
}

class TaskCollabApp extends StatelessWidget {
  const TaskCollabApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => sl<AuthCubit>()..checkAuth(),
        ),
        BlocProvider(
          create: (_) => sl<ProjectCubit>(),
        ),
         BlocProvider(create: (_) => sl<StatusCubit>()),
          BlocProvider(create: (_) => sl<PriorCubit>()),
      ],
      child: MaterialApp.router(
        title: 'TaskCollab',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        routerConfig: AppRouter.router,
      ),
    );
  }
}
