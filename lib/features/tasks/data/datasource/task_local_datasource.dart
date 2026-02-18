import 'package:hive/hive.dart';
import 'package:uuid/uuid.dart';
import '../../../../core/error/exceptions.dart';
import '../model/task_model.dart';
import '../model/comment_model.dart';

abstract class TaskLocalDataSource {
  Future<List<TaskModel>> getTasksByProject(String projectId);
  Future<TaskModel> getTask(String taskId);
  Future<TaskModel> createTask(TaskModel task);
  Future<TaskModel> updateTask(TaskModel task);
  Future<void> deleteTask(String taskId);
  Future<void> deleteTasksByProject(String projectId);
  Future<List<TaskModel>> reorderTasks(
      String projectId, String status, List<String> taskIds);

  Future<List<CommentModel>> getComments(String taskId);
  Future<CommentModel> addComment(CommentModel comment);
  Future<void> deleteComment(String commentId);
}

class TaskLocalDataSourceImpl implements TaskLocalDataSource {
  final Box _tasksBox;
  final Box _commentsBox;
  final Uuid _uuid;

  TaskLocalDataSourceImpl({
    required Box tasksBox,
    required Box commentsBox,
  })  : _tasksBox = tasksBox,
        _commentsBox = commentsBox,
        _uuid = const Uuid();

  @override
  Future<List<TaskModel>> getTasksByProject(String projectId) async {
    final tasks = <TaskModel>[];
    for (final data in _tasksBox.values) {
      final map = Map<dynamic, dynamic>.from(data as Map);
      final task = TaskModel.fromMap(map);
      if (task.projectId == projectId) {
        tasks.add(task);
      }
    }
    tasks.sort((a, b) => a.orderIndex.compareTo(b.orderIndex));
    return tasks;
  }

  @override
  Future<TaskModel> getTask(String taskId) async {
    final data = _tasksBox.get(taskId);
    if (data == null) {
      throw const NotFoundException('Task not found');
    }
    return TaskModel.fromMap(Map<dynamic, dynamic>.from(data as Map));
  }

  @override
  Future<TaskModel> createTask(TaskModel task) async {
    final id = _uuid.v4();
    final existingTasks = await getTasksByProject(task.projectId);
    final statusTasks =
        existingTasks.where((t) => t.status == task.status).toList();

    final newTask = TaskModel(
      id: id,
      projectId: task.projectId,
      title: task.title,
      description: task.description,
      status: task.status,
      priority: task.priority,
      assigneeId: task.assigneeId,
      creatorId: task.creatorId,
      dueDate: task.dueDate,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
      orderIndex: statusTasks.length,
    );
    await _tasksBox.put(id, newTask.toMap());
    return newTask;
  }

  @override
  Future<TaskModel> updateTask(TaskModel task) async {
    final updated = TaskModel(
      id: task.id,
      projectId: task.projectId,
      title: task.title,
      description: task.description,
      status: task.status,
      priority: task.priority,
      assigneeId: task.assigneeId,
      creatorId: task.creatorId,
      dueDate: task.dueDate,
      createdAt: task.createdAt,
      updatedAt: DateTime.now(),
      orderIndex: task.orderIndex,
    );
    await _tasksBox.put(task.id, updated.toMap());
    return updated;
  }

  @override
  Future<void> deleteTask(String taskId) async {
    final commentsToDelete = <String>[];
    for (final entry in _commentsBox.toMap().entries) {
      final map = Map<dynamic, dynamic>.from(entry.value as Map);
      if (map['taskId'] == taskId) {
        commentsToDelete.add(entry.key as String);
      }
    }
    for (final key in commentsToDelete) {
      await _commentsBox.delete(key);
    }
    await _tasksBox.delete(taskId);
  }

  @override
  Future<void> deleteTasksByProject(String projectId) async {
    final tasksToDelete = <String>[];
    for (final entry in _tasksBox.toMap().entries) {
      final map = Map<dynamic, dynamic>.from(entry.value as Map);
      if (map['projectId'] == projectId) {
        tasksToDelete.add(entry.key as String);
      }
    }
    for (final taskId in tasksToDelete) {
      await deleteTask(taskId);
    }
  }

  @override
  Future<List<TaskModel>> reorderTasks(
      String projectId, String status, List<String> taskIds) async {
    final updatedTasks = <TaskModel>[];
    for (int i = 0; i < taskIds.length; i++) {
      final data = _tasksBox.get(taskIds[i]);
      if (data != null) {
        final map = Map<dynamic, dynamic>.from(data as Map);
        final task = TaskModel.fromMap(map);
        final updated = TaskModel(
          id: task.id,
          projectId: task.projectId,
          title: task.title,
          description: task.description,
          status: status,
          priority: task.priority,
          assigneeId: task.assigneeId,
          creatorId: task.creatorId,
          dueDate: task.dueDate,
          createdAt: task.createdAt,
          updatedAt: DateTime.now(),
          orderIndex: i,
        );
        await _tasksBox.put(task.id, updated.toMap());
        updatedTasks.add(updated);
      }
    }
    return updatedTasks;
  }

  @override
  Future<List<CommentModel>> getComments(String taskId) async {
    final comments = <CommentModel>[];
    for (final data in _commentsBox.values) {
      final map = Map<dynamic, dynamic>.from(data as Map);
      final comment = CommentModel.fromMap(map);
      if (comment.taskId == taskId) {
        comments.add(comment);
      }
    }
    comments.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return comments;
  }

  @override
  Future<CommentModel> addComment(CommentModel comment) async {
    final id = _uuid.v4();
    final newComment = CommentModel(
      id: id,
      taskId: comment.taskId,
      userId: comment.userId,
      userName: comment.userName,
      content: comment.content,
      createdAt: DateTime.now(),
    );
    await _commentsBox.put(id, newComment.toMap());
    return newComment;
  }

  @override
  Future<void> deleteComment(String commentId) async {
    await _commentsBox.delete(commentId);
  }
}
