import 'package:freezed_annotation/freezed_annotation.dart';

part 'project_entity.freezed.dart';

@freezed
abstract class ProjectEntity with _$ProjectEntity {
  const ProjectEntity._();

  const factory ProjectEntity({
    required String id,
    required String name,
    required String description,
    required String color,
    required String ownerId,
    required List<String> memberIds,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _ProjectEntity;

  int get memberCount => memberIds.length;
}
