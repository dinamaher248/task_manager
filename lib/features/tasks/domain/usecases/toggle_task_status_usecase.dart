import 'package:dartz/dartz.dart';

import '../../../../core/errors/failure.dart';
import '../entities/task_entity.dart';
import '../repositories/task_repository.dart';

class ToggleTaskStatusUseCase {
  final TaskRepository repository;
  ToggleTaskStatusUseCase(this.repository);

  Future<Either<Failure, TaskEntity>> call(TaskEntity task) => repository.toggleTaskStatus(task);
}
