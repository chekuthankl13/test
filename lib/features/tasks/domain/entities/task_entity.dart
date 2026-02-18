import 'package:freezed_annotation/freezed_annotation.dart';

part 'task_entity.freezed.dart';

@freezed
abstract class TaskEntity with _$TaskEntity {
  const factory TaskEntity({
    required String id,
    required String projectId,
    required String title,
    required String description,
    required String status,
    required String priority,
    required String assigneeId,
    required String creatorId,
    DateTime? dueDate,
    required DateTime createdAt,
    required DateTime updatedAt,
    @Default(0) int orderIndex,
  }) = _TaskEntity;
}
