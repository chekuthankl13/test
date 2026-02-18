import 'package:freezed_annotation/freezed_annotation.dart';
import '../domain/entities/task_entity.dart';

part 'task_board_state.freezed.dart';

@freezed
class TaskBoardState with _$TaskBoardState {
  const factory TaskBoardState.initial() = TaskBoardInitial;
  const factory TaskBoardState.loading() = TaskBoardLoading;
  const factory TaskBoardState.loaded({
    required Map<String, List<TaskEntity>> columns,
    String? message,
  }) = TaskBoardLoaded;
  const factory TaskBoardState.error(String message) = TaskBoardError;
}

extension TaskBoardLoadedX on TaskBoardLoaded {
  List<TaskEntity> get allTasks =>
      columns.values.expand((tasks) => tasks).toList();

  int get totalTasks => allTasks.length;
}
