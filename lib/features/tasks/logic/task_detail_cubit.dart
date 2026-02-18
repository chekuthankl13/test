import 'package:flutter_bloc/flutter_bloc.dart';
import '../domain/entities/comment_entity.dart';
import '../domain/repositories/task_repository.dart';
import 'task_detail_state.dart';

class TaskDetailCubit extends Cubit<TaskDetailState> {
  final TaskRepository _taskRepository;

  TaskDetailCubit(this._taskRepository)
      : super(const TaskDetailState.initial());

  Future<void> loadTaskDetail(String taskId) async {
    emit(const TaskDetailState.loading());

    final taskResult = await _taskRepository.getTask(taskId);
    await taskResult.fold(
      (failure) async => emit(TaskDetailState.error(failure.message)),
      (task) async {
        final commentsResult = await _taskRepository.getComments(taskId);
        commentsResult.fold(
          (failure) => emit(
              TaskDetailState.loaded(task: task, comments: const [])),
          (comments) =>
              emit(TaskDetailState.loaded(task: task, comments: comments)),
        );
      },
    );
  }

  Future<void> addComment({
    required String taskId,
    required String userId,
    required String userName,
    required String content,
  }) async {
    final currentState = state;
    if (currentState is! TaskDetailLoaded) return;

    final comment = CommentEntity(
      id: '',
      taskId: taskId,
      userId: userId,
      userName: userName,
      content: content,
      createdAt: DateTime.now(),
    );

    final result = await _taskRepository.addComment(comment);
    result.fold(
      (failure) => null,
      (newComment) {
        final updatedComments = [newComment, ...currentState.comments];
        emit(TaskDetailState.loaded(
          task: currentState.task,
          comments: updatedComments,
        ));
      },
    );
  }

  Future<void> deleteComment(String commentId) async {
    final currentState = state;
    if (currentState is! TaskDetailLoaded) return;

    final result = await _taskRepository.deleteComment(commentId);
    result.fold(
      (failure) => null,
      (_) {
        final updatedComments = currentState.comments
            .where((c) => c.id != commentId)
            .toList();
        emit(TaskDetailState.loaded(
          task: currentState.task,
          comments: updatedComments,
        ));
      },
    );
  }
}
