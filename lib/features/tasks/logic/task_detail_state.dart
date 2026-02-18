import 'package:freezed_annotation/freezed_annotation.dart';
import '../domain/entities/comment_entity.dart';
import '../domain/entities/task_entity.dart';

part 'task_detail_state.freezed.dart';

@freezed
class TaskDetailState with _$TaskDetailState {
  const factory TaskDetailState.initial() = TaskDetailInitial;
  const factory TaskDetailState.loading() = TaskDetailLoading;
  const factory TaskDetailState.loaded({
    required TaskEntity task,
    required List<CommentEntity> comments,
  }) = TaskDetailLoaded;
  const factory TaskDetailState.error(String message) = TaskDetailError;
}
