import '../../domain/entities/project_entity.dart';

class ProjectModel extends ProjectEntity {
  const ProjectModel({
    required super.id,
    required super.title,
    required super.description,
    required super.status,
  });

  /// Maps a JSONPlaceholder `/posts` item into a SOL project. There is no
  /// "status" field on the mock resource, so it is derived deterministically
  /// from the post id, which keeps it stable across refreshes.
  factory ProjectModel.fromJson(Map<String, dynamic> json) {
    final id = json['id'] as int;
    return ProjectModel(
      id: id,
      title: _capitalize(json['title'] as String),
      description: json['body'] as String,
      status: ProjectStatus.values[id % ProjectStatus.values.length],
    );
  }

  static String _capitalize(String s) => s.isEmpty ? s : '${s[0].toUpperCase()}${s.substring(1)}';
}
