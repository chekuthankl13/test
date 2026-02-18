import 'package:hive/hive.dart';
import 'package:uuid/uuid.dart';
import '../../../../core/error/exceptions.dart';
import '../model/project_model.dart';

abstract class ProjectLocalDataSource {
  Future<List<ProjectModel>> getProjects(String userId);
  Future<ProjectModel> getProject(String projectId);
  Future<ProjectModel> createProject(ProjectModel project);
  Future<ProjectModel> updateProject(ProjectModel project);
  Future<void> deleteProject(String projectId);
}

class ProjectLocalDataSourceImpl implements ProjectLocalDataSource {
  final Box _projectsBox;
  final Uuid _uuid;

  ProjectLocalDataSourceImpl({required Box projectsBox})
      : _projectsBox = projectsBox,
        _uuid = const Uuid();

  @override
  Future<List<ProjectModel>> getProjects(String userId) async {
    final projects = <ProjectModel>[];
    for (final data in _projectsBox.values) {
      final map = Map<dynamic, dynamic>.from(data as Map);
      final project = ProjectModel.fromMap(map);
      if (project.ownerId == userId ||
          project.memberIds.contains(userId)) {
        projects.add(project);
      }
    }
    projects.sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
    return projects;
  }

  @override
  Future<ProjectModel> getProject(String projectId) async {
    final data = _projectsBox.get(projectId);
    if (data == null) {
      throw const NotFoundException('Project not found');
    }
    return ProjectModel.fromMap(Map<dynamic, dynamic>.from(data as Map));
  }

  @override
  Future<ProjectModel> createProject(ProjectModel project) async {
    final id = _uuid.v4();
    final newProject = ProjectModel(
      id: id,
      name: project.name,
      description: project.description,
      color: project.color,
      ownerId: project.ownerId,
      memberIds: [project.ownerId, ...project.memberIds],
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );
    await _projectsBox.put(id, newProject.toMap());
    return newProject;
  }

  @override
  Future<ProjectModel> updateProject(ProjectModel project) async {
    final updated = ProjectModel(
      id: project.id,
      name: project.name,
      description: project.description,
      color: project.color,
      ownerId: project.ownerId,
      memberIds: project.memberIds,
      createdAt: project.createdAt,
      updatedAt: DateTime.now(),
    );
    await _projectsBox.put(project.id, updated.toMap());
    return updated;
  }

  @override
  Future<void> deleteProject(String projectId) async {
    await _projectsBox.delete(projectId);
  }
}
