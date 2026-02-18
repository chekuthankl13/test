import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../features/auth/presentation/login_page.dart';
import '../../features/auth/presentation/register_page.dart';
import '../../features/auth/presentation/splash_page.dart';
import '../../features/projects/presentation/projects_page.dart';
import '../../features/tasks/presentation/pages/task_board_page.dart';
import '../../features/tasks/presentation/pages/task_detail_page.dart';

class AppRouter {
  AppRouter._();

  static final GoRouter router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        pageBuilder: (context, state) => CustomTransitionPage(
          key: state.pageKey,
          child: const SplashPage(),
          transitionsBuilder: _fadeTransition,
        ),
      ),
      GoRoute(
        path: '/login',
        pageBuilder: (context, state) => CustomTransitionPage(
          key: state.pageKey,
          child: const LoginPage(),
          transitionsBuilder: _fadeTransition,
        ),
      ),
      GoRoute(
        path: '/register',
        pageBuilder: (context, state) => CustomTransitionPage(
          key: state.pageKey,
          child: const RegisterPage(),
          transitionsBuilder: _fadeTransition,
        ),
      ),
      GoRoute(
        path: '/projects',
        pageBuilder: (context, state) => CustomTransitionPage(
          key: state.pageKey,
          child: const ProjectsPage(),
          transitionsBuilder: _fadeTransition,
        ),
        routes: [
          GoRoute(
            path: ':projectId',
            pageBuilder: (context, state) {
              final projectId = state.pathParameters['projectId']!;
              return CustomTransitionPage(
                key: state.pageKey,
                child: TaskBoardPage(projectId: projectId),
                transitionsBuilder: _slideTransition,
              );
            },
            routes: [
              GoRoute(
                path: 'tasks/:taskId',
                pageBuilder: (context, state) {
                  final projectId = state.pathParameters['projectId']!;
                  final taskId = state.pathParameters['taskId']!;
                  return CustomTransitionPage(
                    key: state.pageKey,
                    child: TaskDetailPage(
                      projectId: projectId,
                      taskId: taskId,
                    ),
                    transitionsBuilder: _slideTransition,
                  );
                },
              ),
            ],
          ),
        ],
      ),
    ],
  );

  static Widget _fadeTransition(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    return FadeTransition(opacity: animation, child: child);
  }

  static Widget _slideTransition(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    return SlideTransition(
      position: Tween<Offset>(
        begin: const Offset(1, 0),
        end: Offset.zero,
      ).animate(CurvedAnimation(
        parent: animation,
        curve: Curves.easeInOut,
      )),
      child: child,
    );
  }
}
