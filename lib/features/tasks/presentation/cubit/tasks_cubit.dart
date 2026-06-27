import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

import '../../domain/entities/task_entity.dart';
import '../../domain/usecases/add_task_usecase.dart';
import '../../domain/usecases/get_tasks_usecase.dart';
import '../../domain/usecases/toggle_task_status_usecase.dart';

part 'tasks_state.dart';

class TasksCubit extends Cubit<TasksState> {
  final GetTasksUseCase getTasksUseCase;
  final AddTaskUseCase addTaskUseCase;
  final ToggleTaskStatusUseCase toggleTaskStatusUseCase;

  int? _projectId;

  TasksCubit({
    required this.getTasksUseCase,
    required this.addTaskUseCase,
    required this.toggleTaskStatusUseCase,
  }) : super(const TasksInitial());

  Future<void> loadTasks(int projectId) async {
    _projectId = projectId;
    emit(const TasksLoading());
    final result = await getTasksUseCase(projectId);
    result.fold(
      (failure) => emit(TasksError(failure.message)),
      (tasks) => emit(TasksLoaded(tasks)),
    );
  }

  /// Used by pull-to-refresh.
  Future<void> refresh() {
    if (_projectId == null) return Future.value();
    return loadTasks(_projectId!);
  }

  Future<void> toggleStatus(TaskEntity task) async {
    final current = state;
    if (current is! TasksLoaded) return;

    final result = await toggleTaskStatusUseCase(task);
    result.fold(
      (failure) => emit(TasksError(failure.message)),
      (updated) {
        final updatedList = current.tasks.map((t) => t.id == updated.id ? updated : t).toList();
        emit(current.copyWith(tasks: updatedList));
      },
    );
  }

  Future<void> addTask({
    required String title,
    required String description,
    required TaskPriority priority,
  }) async {
    final current = state;
    if (current is! TasksLoaded || _projectId == null) return;

    emit(current.copyWith(isSubmitting: true));

    final result = await addTaskUseCase(AddTaskParams(
      projectId: _projectId!,
      title: title,
      description: description,
      priority: priority,
    ));

    result.fold(
      (failure) => emit(TasksError(failure.message)),
      (newTask) => emit(TasksLoaded([newTask, ...current.tasks])),
    );
  }
}
