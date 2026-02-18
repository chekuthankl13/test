import 'package:dartz/dartz.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/project_entity.dart';
import '../../domain/repositories/project_repository.dart';
import '../datasource/project_local_datasource.dart';
import '../model/project_model.dart';

class ProjectRepositoryImpl implements ProjectRepository {
  final ProjectLocalDataSource _localDataSource;

  ProjectRepositoryImpl(this._localDataSource);

  @override
  Future<Either<Failure, List<ProjectEntity>>> getProjects(
      String userId) async {
    try {
      final projects = await _localDataSource.getProjects(userId);
      return Right(projects.map((p) => p.toEntity()).toList());
    } catch (e) {
      return Left(CacheFailure('Failed to load projects: $e'));
    }
  }

  @override
  Future<Either<Failure, ProjectEntity>> getProject(String projectId) async {
    try {
      final project = await _localDataSource.getProject(projectId);
      return Right(project.toEntity());
    } on NotFoundException catch (e) {
      return Left(NotFoundFailure(e.message));
    } catch (e) {
      return Left(CacheFailure('Failed to load project: $e'));
    }
  }

  @override
  Future<Either<Failure, ProjectEntity>> createProject(
      ProjectEntity project) async {
    try {
      final result = await _localDataSource
          .createProject(ProjectModel.fromEntity(project));
      return Right(result.toEntity());
    } catch (e) {
      return Left(CacheFailure('Failed to create project: $e'));
    }
  }

  @override
  Future<Either<Failure, ProjectEntity>> updateProject(
      ProjectEntity project) async {
    try {
      final result = await _localDataSource
          .updateProject(ProjectModel.fromEntity(project));
      return Right(result.toEntity());
    } catch (e) {
      return Left(CacheFailure('Failed to update project: $e'));
    }
  }

  @override
  Future<Either<Failure, void>> deleteProject(String projectId) async {
    try {
      await _localDataSource.deleteProject(projectId);
      return const Right(null);
    } catch (e) {
      return Left(CacheFailure('Failed to delete project: $e'));
    }
  }
}
