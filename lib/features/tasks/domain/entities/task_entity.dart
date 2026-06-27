import 'package:equatable/equatable.dart';

enum TaskStatus { pending, inProgress, done }
enum TaskPriority { low, medium, high }

extension TaskStatusX on TaskStatus {
  String get label {
    switch (this) {
      case TaskStatus.pending:
        return 'Pending';
      case TaskStatus.inProgress:
        return 'In Progress';
      case TaskStatus.done:
        return 'Done';
    }
  }
}

extension TaskPriorityX on TaskPriority {
  String get label {
    switch (this) {
      case TaskPriority.low:
        return 'Low';
      case TaskPriority.medium:
        return 'Medium';
      case TaskPriority.high:
        return 'High';
    }
  }
}

class TaskEntity extends Equatable {
  final int id;
  final int projectId;
  final String title;
  final String description;
  final TaskStatus status;
  final TaskPriority priority;

  const TaskEntity({
    required this.id,
    required this.projectId,
    required this.title,
    required this.description,
    required this.status,
    required this.priority,
  });

  TaskEntity copyWith({TaskStatus? status}) {
    return TaskEntity(
      id: id,
      projectId: projectId,
      title: title,
      description: description,
      status: status ?? this.status,
      priority: priority,
    );
  }

  @override
  List<Object?> get props => [id, projectId, title, description, status, priority];
}
