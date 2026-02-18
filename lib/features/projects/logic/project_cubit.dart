import 'package:flutter_bloc/flutter_bloc.dart';
import '../domain/entities/project_entity.dart';
import '../domain/repositories/project_repository.dart';
import '../../tasks/domain/repositories/task_repository.dart';
import 'project_state.dart';

class ProjectCubit extends Cubit<ProjectState> {
  final ProjectRepository _projectRepository;
  final TaskRepository _taskRepository;
  String? _currentUserId;

  ProjectCubit(this._projectRepository, this._taskRepository)
      : super(const ProjectState.initial());

  Future<void> loadProjects(String userId) async {
    emit(const ProjectState.loading());
    _currentUserId = userId;
    final result = await _projectRepository.getProjects(userId);
    result.fold(
      (failure) => emit(ProjectState.error(failure.message)),
      (projects) => emit(ProjectState.loaded(projects)),
    );
  }

  Future<void> createProject({
    required String name,
    required String description,
    required String color,
    required String ownerId,
  }) async {
    final project = ProjectEntity(
      id: '',
      name: name,
      description: description,
      color: color,
      ownerId: ownerId,
      memberIds: [ownerId],
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );

    final result = await _projectRepository.createProject(project);
    await result.fold(
      (failure) async => emit(ProjectState.error(failure.message)),
      (created) async {
        final projectsResult =
            await _projectRepository.getProjects(ownerId);
        projectsResult.fold(
          (failure) => emit(ProjectState.error(failure.message)),
          (projects) => emit(ProjectState.actionSuccess(
            message: 'Project created successfully',
            projects: projects,
          )),
        );
      },
    );
  }

  Future<void> updateProject({
    required String id,
    required String name,
    required String description,
    required String color,
  }) async {
    final existingResult = await _projectRepository.getProject(id);
    await existingResult.fold(
      (failure) async => emit(ProjectState.error(failure.message)),
      (existing) async {
        final updated = existing.copyWith(
          name: name,
          description: description,
          color: color,
        );
        final result = await _projectRepository.updateProject(updated);
        await result.fold(
          (failure) async => emit(ProjectState.error(failure.message)),
          (project) async {
            if (_currentUserId != null) {
              final projectsResult =
                  await _projectRepository.getProjects(_currentUserId!);
              projectsResult.fold(
                (failure) => emit(ProjectState.error(failure.message)),
                (projects) => emit(ProjectState.actionSuccess(
                  message: 'Project updated successfully',
                  projects: projects,
                )),
              );
            }
          },
        );
      },
    );
  }

  Future<void> deleteProject({
    required String projectId,
    required String userId,
  }) async {
    await _taskRepository.deleteTasksByProject(projectId);
    final result = await _projectRepository.deleteProject(projectId);
    await result.fold(
      (failure) async => emit(ProjectState.error(failure.message)),
      (_) async {
        final projectsResult =
            await _projectRepository.getProjects(userId);
        projectsResult.fold(
          (failure) => emit(ProjectState.error(failure.message)),
          (projects) => emit(ProjectState.actionSuccess(
            message: 'Project deleted successfully',
            projects: projects,
          )),
        );
      },
    );
  }
}
