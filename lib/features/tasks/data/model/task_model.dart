import '../../domain/entities/task_entity.dart';

class TaskModel {
  final String id;
  final String projectId;
  final String title;
  final String description;
  final String status;
  final String priority;
  final String assigneeId;
  final String creatorId;
  final DateTime? dueDate;
  final DateTime createdAt;
  final DateTime updatedAt;
  final int orderIndex;

  const TaskModel({
    required this.id,
    required this.projectId,
    required this.title,
    required this.description,
    required this.status,
    required this.priority,
    required this.assigneeId,
    required this.creatorId,
    this.dueDate,
    required this.createdAt,
    required this.updatedAt,
    this.orderIndex = 0,
  });

  factory TaskModel.fromEntity(TaskEntity entity) {
    return TaskModel(
      id: entity.id,
      projectId: entity.projectId,
      title: entity.title,
      description: entity.description,
      status: entity.status,
      priority: entity.priority,
      assigneeId: entity.assigneeId,
      creatorId: entity.creatorId,
      dueDate: entity.dueDate,
      createdAt: entity.createdAt,
      updatedAt: entity.updatedAt,
      orderIndex: entity.orderIndex,
    );
  }

  TaskEntity toEntity() {
    return TaskEntity(
      id: id,
      projectId: projectId,
      title: title,
      description: description,
      status: status,
      priority: priority,
      assigneeId: assigneeId,
      creatorId: creatorId,
      dueDate: dueDate,
      createdAt: createdAt,
      updatedAt: updatedAt,
      orderIndex: orderIndex,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'projectId': projectId,
      'title': title,
      'description': description,
      'status': status,
      'priority': priority,
      'assigneeId': assigneeId,
      'creatorId': creatorId,
      'dueDate': dueDate?.toIso8601String(),
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      'orderIndex': orderIndex,
    };
  }

  factory TaskModel.fromMap(Map<dynamic, dynamic> map) {
    return TaskModel(
      id: map['id'] as String,
      projectId: map['projectId'] as String,
      title: map['title'] as String,
      description: map['description'] as String? ?? '',
      status: map['status'] as String,
      priority: map['priority'] as String? ?? 'Medium',
      assigneeId: map['assigneeId'] as String? ?? '',
      creatorId: map['creatorId'] as String,
      dueDate: map['dueDate'] != null
          ? DateTime.parse(map['dueDate'] as String)
          : null,
      createdAt: DateTime.parse(map['createdAt'] as String),
      updatedAt: DateTime.parse(map['updatedAt'] as String),
      orderIndex: map['orderIndex'] as int? ?? 0,
    );
  }
}
