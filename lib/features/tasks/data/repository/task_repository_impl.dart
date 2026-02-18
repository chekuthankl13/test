import 'package:dartz/dartz.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/task_entity.dart';
import '../../domain/entities/comment_entity.dart';
import '../../domain/repositories/task_repository.dart';
import '../datasource/task_local_datasource.dart';
import '../model/task_model.dart';
import '../model/comment_model.dart';

class TaskRepositoryImpl implements TaskRepository {
  final TaskLocalDataSource _localDataSource;

  TaskRepositoryImpl(this._localDataSource);

  @override
  Future<Either<Failure, List<TaskEntity>>> getTasksByProject(
      String projectId) async {
    try {
      final tasks = await _localDataSource.getTasksByProject(projectId);
      return Right(tasks.map((t) => t.toEntity()).toList());
    } catch (e) {
      return Left(CacheFailure('Failed to load tasks: $e'));
    }
  }

  @override
  Future<Either<Failure, TaskEntity>> getTask(String taskId) async {
    try {
      final task = await _localDataSource.getTask(taskId);
      return Right(task.toEntity());
    } on NotFoundException catch (e) {
      return Left(NotFoundFailure(e.message));
    } catch (e) {
      return Left(CacheFailure('Failed to load task: $e'));
    }
  }

  @override
  Future<Either<Failure, TaskEntity>> createTask(TaskEntity task) async {
    try {
      final result =
          await _localDataSource.createTask(TaskModel.fromEntity(task));
      return Right(result.toEntity());
    } catch (e) {
      return Left(CacheFailure('Failed to create task: $e'));
    }
  }

  @override
  Future<Either<Failure, TaskEntity>> updateTask(TaskEntity task) async {
    try {
      final result =
          await _localDataSource.updateTask(TaskModel.fromEntity(task));
      return Right(result.toEntity());
    } catch (e) {
      return Left(CacheFailure('Failed to update task: $e'));
    }
  }

  @override
  Future<Either<Failure, void>> deleteTask(String taskId) async {
    try {
      await _localDataSource.deleteTask(taskId);
      return const Right(null);
    } catch (e) {
      return Left(CacheFailure('Failed to delete task: $e'));
    }
  }

  @override
  Future<Either<Failure, void>> deleteTasksByProject(String projectId) async {
    try {
      await _localDataSource.deleteTasksByProject(projectId);
      return const Right(null);
    } catch (e) {
      return Left(CacheFailure('Failed to delete tasks: $e'));
    }
  }

  @override
  Future<Either<Failure, List<TaskEntity>>> reorderTasks(
      String projectId, String status, List<String> taskIds) async {
    try {
      final tasks =
          await _localDataSource.reorderTasks(projectId, status, taskIds);
      return Right(tasks.map((t) => t.toEntity()).toList());
    } catch (e) {
      return Left(CacheFailure('Failed to reorder tasks: $e'));
    }
  }

  @override
  Future<Either<Failure, List<CommentEntity>>> getComments(
      String taskId) async {
    try {
      final comments = await _localDataSource.getComments(taskId);
      return Right(comments.map((c) => c.toEntity()).toList());
    } catch (e) {
      return Left(CacheFailure('Failed to load comments: $e'));
    }
  }

  @override
  Future<Either<Failure, CommentEntity>> addComment(
      CommentEntity comment) async {
    try {
      final result = await _localDataSource
          .addComment(CommentModel.fromEntity(comment));
      return Right(result.toEntity());
    } catch (e) {
      return Left(CacheFailure('Failed to add comment: $e'));
    }
  }

  @override
  Future<Either<Failure, void>> deleteComment(String commentId) async {
    try {
      await _localDataSource.deleteComment(commentId);
      return const Right(null);
    } catch (e) {
      return Left(CacheFailure('Failed to delete comment: $e'));
    }
  }
}
