import 'package:dartz/dartz.dart';

import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failure.dart';
import '../../domain/entities/task_entity.dart';
import '../../domain/repositories/task_repository.dart';
import '../datasources/task_local_datasource.dart';
import '../datasources/task_remote_datasource.dart';
import '../models/task_model.dart';

/// See the note in `auth_repository_impl.dart` — connectivity is no longer
/// pre-checked with `internet_connection_checker`; Dio's own connection/
/// timeout errors (mapped to [AppException] in [DioConsumer]) are relied on
/// instead, since the pre-check gave false negatives on some emulators.
class TaskRepositoryImpl implements TaskRepository {
  final TaskRemoteDataSource remoteDataSource;
  final TaskLocalDataSource localDataSource;

  TaskRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Future<Either<Failure, List<TaskEntity>>> getTasks(int projectId) async {
    try {
      final remoteTasks = await remoteDataSource.getTasks(projectId);
      final localTasks = await localDataSource.getLocalTasks(projectId);
      final overrides = await localDataSource.getStatusOverrides();

      final merged = <TaskEntity>[
        ...localTasks.map((t) => overrides.containsKey(t.id) ? t.copyWith(status: overrides[t.id]) : t),
        ...remoteTasks.map((t) => overrides.containsKey(t.id) ? t.copyWith(status: overrides[t.id]) : t),
      ];

      return Right(merged);
    } on AppException catch (e) {
      return Left(ServerFailure(message: e.message, code: e.statusCode));
    } catch (_) {
      return const Left(UnknownFailure());
    }
  }

  @override
  Future<Either<Failure, TaskEntity>> addTask({
    required int projectId,
    required String title,
    required String description,
    required TaskPriority priority,
  }) async {
    try {
      final newTask = TaskModel.local(
        id: DateTime.now().millisecondsSinceEpoch,
        projectId: projectId,
        title: title,
        description: description,
        status: TaskStatus.pending,
        priority: priority,
      );
      await localDataSource.addLocalTask(newTask);
      return Right(newTask);
    } catch (_) {
      return const Left(UnknownFailure());
    }
  }

  @override
  Future<Either<Failure, TaskEntity>> toggleTaskStatus(TaskEntity task) async {
    try {
      final nextStatus = task.status == TaskStatus.done ? TaskStatus.pending : TaskStatus.done;
      await localDataSource.setStatusOverride(task.id, nextStatus);
      return Right(task.copyWith(status: nextStatus));
    } catch (_) {
      return const Left(UnknownFailure());
    }
  }
}
