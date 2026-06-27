import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../../../core/di/injection_container.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/theme/typography.dart';
import '../../../../core/widgets/ambient_background.dart';
import '../../../../core/widgets/empty_state.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../core/widgets/loading_view.dart';
import '../../../projects/domain/entities/project_entity.dart';
import '../cubit/tasks_cubit.dart';
import '../widgets/add_task_sheet.dart';
import '../widgets/task_tile.dart';

/// Project Details screen: lists every task belonging to [project].
class ProjectDetailsPage extends StatelessWidget {
  final ProjectEntity project;
  const ProjectDetailsPage({super.key, required this.project});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<TasksCubit>(
      create: (_) => sl<TasksCubit>(param1: project.id),
      child: _ProjectDetailsBody(project: project),
    );
  }
}

class _ProjectDetailsBody extends StatelessWidget {
  final ProjectEntity project;
  const _ProjectDetailsBody({required this.project});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.voidBg,
      body: AmbientBackground(
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(8, 8, 20, 0),
                child: Row(
                  children: [
                    IconButton(
                      onPressed: () => Navigator.of(context).maybePop(),
                      icon:  Icon(Icons.arrow_back_ios_new, color: AppColors.white70, size: 18),
                    ),
                    Expanded(
                      child: Text(
                        project.title,
                        style: AppTypography.display(size: 19),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 4),
              Expanded(
                child: BlocBuilder<TasksCubit, TasksState>(
                  builder: (context, state) {
                    if (state is TasksLoading || state is TasksInitial) {
                      return const LoadingView();
                    }
                    if (state is TasksError) {
                      return ErrorView(
                        message: state.message,
                        onRetry: () => context.read<TasksCubit>().refresh(),
                      );
                    }
                    final tasks = (state as TasksLoaded).tasks;
                    if (tasks.isEmpty) {
                      return const EmptyStateWidget(
                        icon: FontAwesomeIcons.listCheck,
                        title: 'No tasks yet',
                        message: 'Add your first task to get this project moving.',
                      );
                    }
                    return RefreshIndicator(
                      color: AppColors.blueGlow,
                      backgroundColor: AppColors.bgDeep,
                      onRefresh: () => context.read<TasksCubit>().refresh(),
                      child: ListView.builder(
                        padding: const EdgeInsets.fromLTRB(20, 8, 20, 100),
                        itemCount: tasks.length,
                        itemBuilder: (context, index) {
                          final task = tasks[index];
                          return TaskTile(
                            task: task,
                            onToggleDone: () => context.read<TasksCubit>().toggleStatus(task),
                          );
                        },
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.purple500,
        onPressed: () {
          final tasksCubit = context.read<TasksCubit>();
          showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            backgroundColor: AppColors.bgDeep,
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
            ),
            builder: (sheetContext) => BlocProvider.value(
              value: tasksCubit,
              child: const AddTaskSheet(),
            ),
          );
        },
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}
