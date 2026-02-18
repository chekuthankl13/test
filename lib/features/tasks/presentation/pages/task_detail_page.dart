import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/di/service_locator.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/date_utils.dart';
import '../../../auth/logic/auth_cubit.dart';
import '../../../auth/logic/auth_state.dart';
import '../../domain/entities/task_entity.dart';
import '../../logic/task_board_cubit.dart';
import '../../logic/task_detail_cubit.dart';
import '../../logic/task_detail_state.dart';

class TaskDetailPage extends StatelessWidget {
  final String projectId;
  final String taskId;

  const TaskDetailPage({
    super.key,
    required this.projectId,
    required this.taskId,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<TaskDetailCubit>()..loadTaskDetail(taskId),
      child: _TaskDetailView(projectId: projectId, taskId: taskId),
    );
  }
}

class _TaskDetailView extends StatelessWidget {
  final String projectId;
  final String taskId;

  const _TaskDetailView({required this.projectId, required this.taskId});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final authState = context.watch<AuthCubit>().state;
    final user = authState is AuthAuthenticated ? authState.user : null;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => context.pop(),
        ),
        title: const Text('Task Details'),
        actions: [
          BlocBuilder<TaskDetailCubit, TaskDetailState>(
            builder: (context, state) {
              if (state is! TaskDetailLoaded) return const SizedBox.shrink();
              return PopupMenuButton<String>(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                onSelected: (value) {
                  if (value == 'delete') {
                    _showDeleteDialog(context, state.task);
                  }
                },
                itemBuilder: (context) => [
                  PopupMenuItem(
                    value: 'delete',
                    child: Row(
                      children: [
                        Icon(
                          Icons.delete_outline,
                          size: 18,
                          color: theme.colorScheme.error,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'Delete',
                          style: TextStyle(color: theme.colorScheme.error),
                        ),
                      ],
                    ),
                  ),
                ],
              );
            },
          ),
        ],
      ),
      body: BlocBuilder<TaskDetailCubit, TaskDetailState>(
        builder: (context, state) {
          if (state is TaskDetailLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state is TaskDetailError) {
            return Center(child: Text(state.message));
          }
          if (state is! TaskDetailLoaded) {
            return const SizedBox.shrink();
          }

          final task = state.task;
          final comments = state.comments;
          final priorityColor = AppTheme.getPriorityColor(task.priority);
          final statusColor = AppTheme.getStatusColor(task.status);

          return SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(task.title, style: theme.textTheme.headlineMedium),
                const SizedBox(height: 16),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    _buildInfoChip(
                      icon: AppTheme.getStatusIcon(task.status),
                      label: task.status,
                      color: statusColor,
                      onTap: () => _showStatusPicker(context, task),
                    ),
                    _buildInfoChip(
                      icon: Icons.flag_rounded,
                      label: task.priority,
                      color: priorityColor,
                      onTap: () => _showPriorityPicker(context, task),
                    ),
                    if (task.dueDate != null)
                      _buildInfoChip(
                        icon: Icons.calendar_today_rounded,
                        label: AppDateUtils.formatDate(task.dueDate!),
                        color: AppDateUtils.isOverdue(task.dueDate!)
                            ? theme.colorScheme.error
                            : theme.colorScheme.primary,
                        onTap: () => _pickDueDate(context, task),
                      ),
                  ],
                ),
                const SizedBox(height: 24),
                if (task.description.isNotEmpty) ...[
                  Text('Description', style: theme.textTheme.titleMedium),
                  const SizedBox(height: 8),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: theme.colorScheme.outline.withValues(alpha: 0.3),
                      ),
                    ),
                    child: Text(
                      task.description,
                      style: theme.textTheme.bodyLarge,
                    ),
                  ),
                  const SizedBox(height: 24),
                ],
                if (task.dueDate == null) ...[
                  OutlinedButton.icon(
                    onPressed: () => _pickDueDate(context, task),
                    icon: const Icon(Icons.calendar_today_rounded, size: 18),
                    label: const Text('Add Due Date'),
                  ),
                  const SizedBox(height: 24),
                ],
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: theme.colorScheme.outline.withValues(alpha: 0.3),
                    ),
                  ),
                  child: Column(
                    children: [
                      _buildMetaRow(
                        theme,
                        'Created',
                        AppDateUtils.formatDateTime(task.createdAt),
                      ),
                      const Divider(height: 20),
                      _buildMetaRow(
                        theme,
                        'Updated',
                        AppDateUtils.formatRelative(task.updatedAt),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 32),
                Row(
                  children: [
                    Text('Comments', style: theme.textTheme.titleLarge),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.primary.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        '${comments.length}',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: theme.colorScheme.primary,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                _CommentInput(
                  onSubmit: (content) {
                    if (user != null) {
                      context.read<TaskDetailCubit>().addComment(
                        taskId: taskId,
                        userId: user.id,
                        userName: user.name,
                        content: content,
                      );
                    }
                  },
                ),
                const SizedBox(height: 16),
                ...comments.map((comment) {
                  return Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: theme.colorScheme.outline.withValues(alpha: 0.2),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            CircleAvatar(
                              radius: 14,
                              backgroundColor: theme.colorScheme.primary
                                  .withValues(alpha: 0.15),
                              child: Text(
                                comment.userName.isNotEmpty
                                    ? comment.userName[0].toUpperCase()
                                    : '?',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: theme.colorScheme.primary,
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    comment.userName,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w600,
                                      fontSize: 13,
                                    ),
                                  ),
                                  Text(
                                    AppDateUtils.formatRelative(
                                      comment.createdAt,
                                    ),
                                    style: TextStyle(
                                      fontSize: 11,
                                      color: theme.colorScheme.onSurface
                                          .withValues(alpha: 0.4),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            if (user != null && comment.userId == user.id)
                              IconButton(
                                icon: Icon(
                                  Icons.delete_outline,
                                  size: 16,
                                  color: theme.colorScheme.error.withValues(
                                    alpha: 0.6,
                                  ),
                                ),
                                onPressed: () {
                                  context.read<TaskDetailCubit>().deleteComment(
                                    comment.id,
                                  );
                                },
                              ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          comment.content,
                          style: theme.textTheme.bodyMedium,
                        ),
                      ],
                    ),
                  );
                }),
                const SizedBox(height: 40),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildInfoChip({
    required IconData icon,
    required String label,
    required Color color,
    VoidCallback? onTap,
  }) {
    return InkWell(
      borderRadius: BorderRadius.circular(8),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 16, color: color),
            const SizedBox(width: 6),
            Text(
              label,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMetaRow(ThemeData theme, String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: theme.textTheme.bodyMedium),
        Text(
          value,
          style: theme.textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.w500,
            color: theme.colorScheme.onSurface,
          ),
        ),
      ],
    );
  }

  void _showStatusPicker(BuildContext context, TaskEntity task) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Change Status',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            ...AppConstants.taskStatuses.map((status) {
              final color = AppTheme.getStatusColor(status);
              final isSelected = status == task.status;
              return ListTile(
                leading: Icon(AppTheme.getStatusIcon(status), color: color),
                title: Text(status),
                trailing: isSelected ? Icon(Icons.check, color: color) : null,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                onTap: () {
                  Navigator.pop(ctx);
                  if (!isSelected) {
                    final updated = task.copyWith(status: status);
                    _updateTaskFromDetail(context, updated);
                  }
                },
              );
            }),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }

  void _showPriorityPicker(BuildContext context, TaskEntity task) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Change Priority',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            ...AppConstants.priorities.map((priority) {
              final color = AppTheme.getPriorityColor(priority);
              final isSelected = priority == task.priority;
              return ListTile(
                leading: Icon(Icons.flag_rounded, color: color),
                title: Text(priority),
                trailing: isSelected ? Icon(Icons.check, color: color) : null,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                onTap: () {
                  Navigator.pop(ctx);
                  if (!isSelected) {
                    final updated = task.copyWith(priority: priority);
                    _updateTaskFromDetail(context, updated);
                  }
                },
              );
            }),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }

  void _pickDueDate(BuildContext context, TaskEntity task) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: task.dueDate ?? DateTime.now().add(const Duration(days: 1)),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (picked != null && context.mounted) {
      final updated = task.copyWith(dueDate: picked);
      _updateTaskFromDetail(context, updated);
    }
  }

  void _updateTaskFromDetail(BuildContext context, TaskEntity updated) {
    context.read<TaskDetailCubit>().loadTaskDetail(updated.id);
    sl<TaskBoardCubit>().updateTask(updated);
  }

  void _showDeleteDialog(BuildContext context, TaskEntity task) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete Task'),
        content: Text('Are you sure you want to delete "${task.title}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.error,
            ),
            onPressed: () {
              Navigator.pop(ctx);
              sl<TaskBoardCubit>().deleteTask(
                taskId: task.id,
                projectId: projectId,
              );
              context.pop();
            },
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }
}

class _CommentInput extends StatefulWidget {
  final Function(String) onSubmit;

  const _CommentInput({required this.onSubmit});

  @override
  State<_CommentInput> createState() => _CommentInputState();
}

class _CommentInputState extends State<_CommentInput> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    
    return Row(
      children: [
        Expanded(
          child: TextField(
            controller: _controller,
            textCapitalization: TextCapitalization.sentences,
            decoration: InputDecoration(
              hintText: 'Add a comment...',
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 14,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: Colors.green),
              ),
            ),
          ),
        ),
        const SizedBox(width: 8),
        IconButton.filled(
          onPressed: () {
            final text = _controller.text.trim();
            if (text.isNotEmpty) {
              widget.onSubmit(text);
              _controller.clear();
            }
          },
          icon: const Icon(Icons.send_rounded, size: 20),
          style: IconButton.styleFrom(
            backgroundColor: Colors.green,

            padding: const EdgeInsets.all(12),
          ),
        ),
      ],
    );
  }
}
