import 'package:freezed_annotation/freezed_annotation.dart';
import '../domain/entities/project_entity.dart';

part 'project_state.freezed.dart';

@freezed
class ProjectState with _$ProjectState {
  const factory ProjectState.initial() = ProjectInitial;
  const factory ProjectState.loading() = ProjectLoading;
  const factory ProjectState.loaded(List<ProjectEntity> projects) =
      ProjectLoaded;
  const factory ProjectState.error(String message) = ProjectError;
  const factory ProjectState.actionSuccess({
    required String message,
    required List<ProjectEntity> projects,
  }) = ProjectActionSuccess;
}
