import 'package:dartz/dartz.dart';

import '../../../../core/errors/failure.dart';
import '../entities/task_entity.dart';
import '../repositories/task_repository.dart';

class AddTaskParams {
  final int projectId;
  final String title;
  final String description;
  final TaskPriority priority;

  AddTaskParams({
    required this.projectId,
    required this.title,
    required this.description,
    required this.priority,
  });
}

class AddTaskUseCase {
  final TaskRepository repository;
  AddTaskUseCase(this.repository);

  Future<Either<Failure, TaskEntity>> call(AddTaskParams params) {
    return repository.addTask(
      projectId: params.projectId,
      title: params.title,
      description: params.description,
      priority: params.priority,
    );
  }
}
