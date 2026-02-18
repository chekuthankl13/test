import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/task_entity.dart';
import '../entities/comment_entity.dart';

abstract class TaskRepository {
  Future<Either<Failure, List<TaskEntity>>> getTasksByProject(String projectId);
  Future<Either<Failure, TaskEntity>> getTask(String taskId);
  Future<Either<Failure, TaskEntity>> createTask(TaskEntity task);
  Future<Either<Failure, TaskEntity>> updateTask(TaskEntity task);
  Future<Either<Failure, void>> deleteTask(String taskId);
  Future<Either<Failure, void>> deleteTasksByProject(String projectId);
  Future<Either<Failure, List<TaskEntity>>> reorderTasks(
      String projectId, String status, List<String> taskIds);

  Future<Either<Failure, List<CommentEntity>>> getComments(String taskId);
  Future<Either<Failure, CommentEntity>> addComment(CommentEntity comment);
  Future<Either<Failure, void>> deleteComment(String commentId);
}
