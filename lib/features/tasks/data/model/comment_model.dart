import '../../domain/entities/comment_entity.dart';

class CommentModel {
  final String id;
  final String taskId;
  final String userId;
  final String userName;
  final String content;
  final DateTime createdAt;

  const CommentModel({
    required this.id,
    required this.taskId,
    required this.userId,
    required this.userName,
    required this.content,
    required this.createdAt,
  });

  factory CommentModel.fromEntity(CommentEntity entity) {
    return CommentModel(
      id: entity.id,
      taskId: entity.taskId,
      userId: entity.userId,
      userName: entity.userName,
      content: entity.content,
      createdAt: entity.createdAt,
    );
  }

  CommentEntity toEntity() {
    return CommentEntity(
      id: id,
      taskId: taskId,
      userId: userId,
      userName: userName,
      content: content,
      createdAt: createdAt,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'taskId': taskId,
      'userId': userId,
      'userName': userName,
      'content': content,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory CommentModel.fromMap(Map<dynamic, dynamic> map) {
    return CommentModel(
      id: map['id'] as String,
      taskId: map['taskId'] as String,
      userId: map['userId'] as String,
      userName: map['userName'] as String? ?? 'Unknown',
      content: map['content'] as String,
      createdAt: DateTime.parse(map['createdAt'] as String),
    );
  }
}
