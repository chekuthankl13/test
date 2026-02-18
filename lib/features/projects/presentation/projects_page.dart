import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../auth/logic/auth_cubit.dart';
import '../../auth/logic/auth_state.dart';
import '../logic/project_cubit.dart';
import '../logic/project_state.dart';
import 'widgets/project_card.dart';
import 'widgets/project_form_dialog.dart';
import '../domain/entities/project_entity.dart';

class ProjectsPage extends StatefulWidget {
  const ProjectsPage({super.key});

  @override
  State<ProjectsPage> createState() => _ProjectsPageState();
}

class _ProjectsPageState extends State<ProjectsPage> {
  bool _loaded = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_loaded) {
      final authState = context.read<AuthCubit>().state;
      if (authState is AuthAuthenticated) {
        context.read<ProjectCubit>().loadProjects(authState.user.id);
        _loaded = true;
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final authState = context.watch<AuthCubit>().state;

    if (authState is! AuthAuthenticated) {
      return const SizedBox.shrink();
    }

    final user = authState.user;

    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [Text('My Projects', style: theme.textTheme.headlineSmall)],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: PopupMenuButton<String>(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              offset: const Offset(0, 48),
              child: CircleAvatar(
                backgroundColor: Color(
                  int.parse(user.avatarColor.replaceFirst('#', '0xFF')),
                ),
                radius: 18,
                child: Text(
                  user.initials,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              onSelected: (value) {
                if (value == 'logout') {
                  _showLogoutDialog(context);
                }
              },
              itemBuilder: (context) => [
                PopupMenuItem(
                  enabled: false,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(user.name, style: theme.textTheme.titleMedium),
                      Text(user.email, style: theme.textTheme.bodyMedium),
                    ],
                  ),
                ),
                const PopupMenuDivider(),
                const PopupMenuItem(
                  value: 'logout',
                  child: Row(
                    children: [
                      Icon(Icons.logout_rounded, size: 18),
                      SizedBox(width: 8),
                      Text('Sign Out'),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      body: BlocConsumer<ProjectCubit, ProjectState>(
        listener: (context, state) {
          if (state is ProjectActionSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: const Color.fromARGB(255, 110, 174, 161),
              ),
            );
          } else if (state is ProjectError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: theme.colorScheme.error,
              ),
            );
          }
        },
        builder: (context, state) {
          List<ProjectEntity> projects = [];

          if (state is ProjectLoaded) {
            projects = state.projects;
          } else if (state is ProjectActionSuccess) {
            projects = state.projects;
          } else if (state is ProjectLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (projects.isEmpty) {
            return _buildEmptyState(context, user.id);
          }

          return RefreshIndicator(
            onRefresh: () async {
              context.read<ProjectCubit>().loadProjects(user.id);
            },
            child: ListView.builder(
              padding: const EdgeInsets.all(20),
              itemCount: projects.length,
              itemBuilder: (context, index) {
                final project = projects[index];
                return ProjectCard(
                  project: project,
                  onTap: () => context.push('/projects/${project.id}'),
                  onEdit: () => _showEditDialog(context, project, user.id),
                  onDelete: () => _showDeleteDialog(context, project, user.id),
                );
              },
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showCreateDialog(context, user.id),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(10),
        ),
        backgroundColor: Colors.green,
        child: Icon(CupertinoIcons.add),
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context, String userId) {
    final theme = Theme.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                color: Colors.green.shade100,
                borderRadius: BorderRadius.circular(24),
              ),
              child: Icon(
                Icons.folder_open_rounded,
                size: 48,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 24),
            Text('No Projects Yet', style: theme.textTheme.headlineSmall),
            const SizedBox(height: 8),
            Text(
              'Create your first project to start\norganizing your tasks',
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyLarge,
            ),
            const SizedBox(height: 32),
            ElevatedButton.icon(
              onPressed: () => _showCreateDialog(context, userId),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
              icon: const Icon(Icons.add_rounded),
              label: const Text('Create Project'),
            ),
          ],
        ),
      ),
    );
  }

  void _showCreateDialog(BuildContext context, String userId) async {
    final result = await showDialog<Map<String, String>>(
      context: context,
      builder: (_) => const ProjectFormDialog(),
    );
    if (result != null && context.mounted) {
      context.read<ProjectCubit>().createProject(
        name: result['name']!,
        description: result['description']!,
        color: result['color']!,
        ownerId: userId,
      );
    }
  }

  void _showEditDialog(
    BuildContext context,
    ProjectEntity project,
    String userId,
  ) async {
    final result = await showDialog<Map<String, String>>(
      context: context,
      builder: (_) => ProjectFormDialog(project: project),
    );
    if (result != null && context.mounted) {
      context.read<ProjectCubit>().updateProject(
        id: project.id,
        name: result['name']!,
        description: result['description']!,
        color: result['color']!,
      );
    }
  }

  void _showDeleteDialog(
    BuildContext context,
    ProjectEntity project,
    String userId,
  ) {
    final theme = Theme.of(context);
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete Project'),
        content: Text(
          'Are you sure you want to delete "${project.name}"? This will also delete all associated tasks.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: theme.colorScheme.error,
            ),
            onPressed: () {
              Navigator.pop(ctx);
              context.read<ProjectCubit>().deleteProject(
                projectId: project.id,
                userId: userId,
              );
            },
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Sign Out'),
        content: const Text('Are you sure you want to sign out?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(ctx);
              context.read<AuthCubit>().logout();
              context.go('/login');
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
            child: const Text('Sign Out'),
          ),
        ],
      ),
    );
  }
}
