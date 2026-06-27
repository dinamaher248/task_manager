import 'package:dartz/dartz.dart';

import '../../../../core/errors/failure.dart';
import '../entities/task_entity.dart';

abstract class TaskRepository {
  Future<Either<Failure, List<TaskEntity>>> getTasks(int projectId);

  Future<Either<Failure, TaskEntity>> addTask({
    required int projectId,
    required String title,
    required String description,
    required TaskPriority priority,
  });

  Future<Either<Failure, TaskEntity>> toggleTaskStatus(TaskEntity task);
}
