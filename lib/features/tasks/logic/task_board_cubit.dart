import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/constants/app_constants.dart';
import '../domain/entities/task_entity.dart';
import '../domain/repositories/task_repository.dart';
import 'task_board_state.dart';

class TaskBoardCubit extends Cubit<TaskBoardState> {
  final TaskRepository _taskRepository;

  TaskBoardCubit(this._taskRepository) : super(const TaskBoardState.initial());

  Map<String, List<TaskEntity>> _organizeByStatus(List<TaskEntity> tasks) {
    final columns = <String, List<TaskEntity>>{};
    for (final status in AppConstants.taskStatuses) {
      columns[status] = tasks
          .where((t) => t.status == status)
          .toList()
        ..sort((a, b) => a.orderIndex.compareTo(b.orderIndex));
    }
    return columns;
  }

  Future<void> loadTasks(String projectId) async {
    emit(const TaskBoardState.loading());
    final result = await _taskRepository.getTasksByProject(projectId);
    result.fold(
      (failure) => emit(TaskBoardState.error(failure.message)),
      (tasks) => emit(TaskBoardState.loaded(columns: _organizeByStatus(tasks))),
    );
  }

  Future<void> createTask({
    required String projectId,
    required String title,
    required String description,
    required String status,
    required String priority,
    required String creatorId,
    DateTime? dueDate,
  }) async {
    final task = TaskEntity(
      id: '',
      projectId: projectId,
      title: title,
      description: description,
      status: status,
      priority: priority,
      assigneeId: creatorId,
      creatorId: creatorId,
      dueDate: dueDate,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );

    final result = await _taskRepository.createTask(task);
    await result.fold(
      (failure) async => emit(TaskBoardState.error(failure.message)),
      (created) async {
        final tasksResult =
            await _taskRepository.getTasksByProject(projectId);
        tasksResult.fold(
          (failure) => emit(TaskBoardState.error(failure.message)),
          (tasks) => emit(TaskBoardState.loaded(
            columns: _organizeByStatus(tasks),
            message: 'Task created successfully',
          )),
        );
      },
    );
  }

  Future<void> updateTask(TaskEntity task) async {
    final result = await _taskRepository.updateTask(task);
    await result.fold(
      (failure) async => emit(TaskBoardState.error(failure.message)),
      (updated) async {
        final tasksResult =
            await _taskRepository.getTasksByProject(updated.projectId);
        tasksResult.fold(
          (failure) => emit(TaskBoardState.error(failure.message)),
          (tasks) => emit(TaskBoardState.loaded(
            columns: _organizeByStatus(tasks),
            message: 'Task updated',
          )),
        );
      },
    );
  }

  Future<void> moveTask({
    required String taskId,
    required String newStatus,
    required String projectId,
  }) async {
    final taskResult = await _taskRepository.getTask(taskId);
    await taskResult.fold(
      (failure) async => emit(TaskBoardState.error(failure.message)),
      (task) async {
        final updated = task.copyWith(
          status: newStatus,
          updatedAt: DateTime.now(),
        );
        final result = await _taskRepository.updateTask(updated);
        await result.fold(
          (failure) async => emit(TaskBoardState.error(failure.message)),
          (movedTask) async {
            final tasksResult =
                await _taskRepository.getTasksByProject(projectId);
            tasksResult.fold(
              (failure) => emit(TaskBoardState.error(failure.message)),
              (tasks) =>
                  emit(TaskBoardState.loaded(columns: _organizeByStatus(tasks))),
            );
          },
        );
      },
    );
  }

  Future<void> deleteTask({
    required String taskId,
    required String projectId,
  }) async {
    final result = await _taskRepository.deleteTask(taskId);
    await result.fold(
      (failure) async => emit(TaskBoardState.error(failure.message)),
      (_) async {
        final tasksResult =
            await _taskRepository.getTasksByProject(projectId);
        tasksResult.fold(
          (failure) => emit(TaskBoardState.error(failure.message)),
          (tasks) => emit(TaskBoardState.loaded(
            columns: _organizeByStatus(tasks),
            message: 'Task deleted',
          )),
        );
      },
    );
  }

  Future<void> reorderTasks({
    required String projectId,
    required String status,
    required List<String> taskIds,
  }) async {
    final result = await _taskRepository.reorderTasks(
      projectId,
      status,
      taskIds,
    );
    await result.fold(
      (failure) async => emit(TaskBoardState.error(failure.message)),
      (_) async {
        final tasksResult =
            await _taskRepository.getTasksByProject(projectId);
        tasksResult.fold(
          (failure) => emit(TaskBoardState.error(failure.message)),
          (tasks) =>
              emit(TaskBoardState.loaded(columns: _organizeByStatus(tasks))),
        );
      },
    );
  }
}
