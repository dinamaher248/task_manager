part of 'tasks_cubit.dart';

abstract class TasksState extends Equatable {
  const TasksState();

  @override
  List<Object?> get props => [];
}

class TasksInitial extends TasksState {
  const TasksInitial();
}

class TasksLoading extends TasksState {
  const TasksLoading();
}

class TasksLoaded extends TasksState {
  final List<TaskEntity> tasks;
  final bool isSubmitting;

  const TasksLoaded(this.tasks, {this.isSubmitting = false});

  TasksLoaded copyWith({List<TaskEntity>? tasks, bool? isSubmitting}) {
    return TasksLoaded(tasks ?? this.tasks, isSubmitting: isSubmitting ?? this.isSubmitting);
  }

  @override
  List<Object?> get props => [tasks, isSubmitting];
}

class TasksError extends TasksState {
  final String message;
  const TasksError(this.message);

  @override
  List<Object?> get props => [message];
}
