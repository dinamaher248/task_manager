import '../../domain/entities/task_entity.dart';

class TaskModel extends TaskEntity {
  const TaskModel({
    required super.id,
    required super.projectId,
    required super.title,
    required super.description,
    required super.status,
    required super.priority,
  });

  /// Maps a JSONPlaceholder `/comments` item into a SOL task. Neither
  /// "status" nor "priority" exist on the mock resource, so both are
  /// derived deterministically from the comment id, keeping them stable
  /// across refreshes (any later "mark as done" is then layered on top via
  /// [TaskLocalDataSource] status overrides).
  factory TaskModel.fromJson(Map<String, dynamic> json) {
    final id = json['id'] as int;
    return TaskModel(
      id: id,
      projectId: json['postId'] as int,
      title: _titleCase(json['name'] as String),
      description: json['body'] as String,
      status: TaskStatus.values[id % TaskStatus.values.length],
      priority: TaskPriority.values[(id ~/ 3) % TaskPriority.values.length],
    );
  }

  factory TaskModel.local({
    required int id,
    required int projectId,
    required String title,
    required String description,
    required TaskStatus status,
    required TaskPriority priority,
  }) {
    return TaskModel(
      id: id,
      projectId: projectId,
      title: title,
      description: description,
      status: status,
      priority: priority,
    );
  }

  Map<String, dynamic> toCacheJson() => {
        'id': id,
        'projectId': projectId,
        'title': title,
        'description': description,
        'status': status.index,
        'priority': priority.index,
      };

  factory TaskModel.fromCacheJson(Map<String, dynamic> json) {
    return TaskModel(
      id: json['id'] as int,
      projectId: json['projectId'] as int,
      title: json['title'] as String,
      description: json['description'] as String,
      status: TaskStatus.values[json['status'] as int],
      priority: TaskPriority.values[json['priority'] as int],
    );
  }

  static String _titleCase(String s) {
    if (s.isEmpty) return s;
    return s.split(' ').map((w) => w.isEmpty ? w : '${w[0].toUpperCase()}${w.substring(1)}').join(' ');
  }
}
