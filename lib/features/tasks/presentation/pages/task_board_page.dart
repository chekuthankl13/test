import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/di/service_locator.dart';
import '../../../auth/logic/auth_cubit.dart';
import '../../../auth/logic/auth_state.dart';
import '../../logic/task_board_cubit.dart';
import '../../logic/task_board_state.dart';
import '../widgets/kanban_column.dart';
import '../widgets/create_task_dialog.dart';

class TaskBoardPage extends StatelessWidget {
  final String projectId;

  const TaskBoardPage({super.key, required this.projectId});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<TaskBoardCubit>()..loadTasks(projectId),
      child: _TaskBoardView(projectId: projectId),
    );
  }
}

class _TaskBoardView extends StatelessWidget {
  final String projectId;

  const _TaskBoardView({required this.projectId});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final authState = context.watch<AuthCubit>().state;
    final userId = authState is AuthAuthenticated ? authState.user.id : '';

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => context.go('/projects'),
        ),
        title: const Text('Task Board'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh_rounded),
            onPressed: () {
              context.read<TaskBoardCubit>().loadTasks(projectId);
            },
          ),
        ],
      ),
      body: BlocConsumer<TaskBoardCubit, TaskBoardState>(
        listener: (context, state) {
          if (state is TaskBoardLoaded && state.message != null) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message!),
                backgroundColor: const Color(0xFF00B894),
                duration: const Duration(seconds: 2),
              ),
            );
          } else if (state is TaskBoardError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: theme.colorScheme.error,
              ),
            );
          }
        },
        builder: (context, state) {
          if (state is TaskBoardLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is TaskBoardLoaded) {
            return _buildBoard(context, state, userId);
          }

          return const Center(child: Text('Something went wrong'));
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showCreateTaskDialog(context, userId),
        backgroundColor: Colors.green,
        child: const Icon(Icons.add_rounded),
      ),
    );
  }

  Widget _buildBoard(
    BuildContext context,
    TaskBoardLoaded state,
    String userId,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 8),
          child: Row(
            children: [
              _buildSummaryChip(
                context,
                '${state.totalTasks} tasks',
                Icons.checklist_rounded,
              ),
              const SizedBox(width: 8),
              _buildSummaryChip(
                context,
                '${state.columns[AppConstants.statusDone]?.length ?? 0} done',
                Icons.check_circle_outline,
              ),
            ],
          ),
        ),
        Expanded(
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: AppConstants.taskStatuses.map((status) {
                return SizedBox(
                  height: double.infinity,
                  child: KanbanColumn(
                    status: status,
                    tasks: state.columns[status] ?? [],
                    onTaskTap: (task) {
                      context.push('/projects/$projectId/tasks/${task.id}');
                    },
                    onTaskDrop: (taskId, newStatus) {
                      context.read<TaskBoardCubit>().moveTask(
                        taskId: taskId,
                        newStatus: newStatus,
                        projectId: projectId,
                      );
                    },
                    onAddTask: () =>
                        _showCreateTaskDialog(context, userId, status: status),
                  ),
                );
              }).toList(),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSummaryChip(BuildContext context, String label, IconData icon) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.green.shade100,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: theme.colorScheme.primary),
          const SizedBox(width: 6),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  void _showCreateTaskDialog(
    BuildContext context,
    String userId, {
    String status = 'To Do',
  }) async {
    final result = await showDialog<Map<String, dynamic>>(
      context: context,
      builder: (_) => CreateTaskDialog(initialStatus: status),
    );
    if (result != null && context.mounted) {
      context.read<TaskBoardCubit>().createTask(
        projectId: projectId,
        title: result['title'] as String,
        description: result['description'] as String,
        status: result['status'] as String,
        priority: result['priority'] as String,
        creatorId: userId,
        dueDate: result['dueDate'] as DateTime?,
      );
    }
  }
}
