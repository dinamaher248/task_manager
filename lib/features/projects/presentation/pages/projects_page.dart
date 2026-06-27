import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/di/injection_container.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/theme/typography.dart';
import '../../../../core/widgets/ambient_background.dart';
import '../../../../core/widgets/empty_state.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../core/widgets/loading_view.dart';
import '../../../../core/widgets/sol_logo.dart';
import '../../../../core/routes/routes.dart';
import '../../../tasks/presentation/pages/project_details_page.dart';
import '../cubit/projects_cubit.dart';
import '../widgets/project_card.dart';

/// Home / Projects screen.
class ProjectsPage extends StatelessWidget {
  const ProjectsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ProjectsCubit>(
      create: (_) => sl<ProjectsCubit>()..loadProjects(),
      child: const _ProjectsBody(),
    );
  }
}

class _ProjectsBody extends StatelessWidget {
  const _ProjectsBody();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.voidBg,
      body: AmbientBackground(
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(22, 22, 22, 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const SolLogo(),
                    Text('PROJECTS', style: AppTypography.mono()),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 22),
                child: ShaderMask(
                  shaderCallback: (rect) => AppColors.headlineGradient.createShader(rect),
                  child: Text('Your Workspace', style: AppTypography.display(size: 24)),
                ),
              ),
              const SizedBox(height: 4),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 22),
                child: Text(
                  'Everything you and your collaborators are building.',
                  style: AppTypography.body(color: AppColors.white50),
                ),
              ),
              const SizedBox(height: 18),
              Expanded(
                child: BlocBuilder<ProjectsCubit, ProjectsState>(
                  builder: (context, state) {
                    if (state is ProjectsLoading || state is ProjectsInitial) {
                      return const LoadingView();
                    }
                    if (state is ProjectsError) {
                      return ErrorView(
                        message: state.message,
                        onRetry: () => context.read<ProjectsCubit>().refresh(),
                      );
                    }
                    final projects = (state as ProjectsLoaded).projects;
                    if (projects.isEmpty) {
                      return const EmptyStateWidget(
                        title: 'No projects yet',
                        message: 'Projects you create or join will show up here.',
                      );
                    }
                    return RefreshIndicator(
                      color: AppColors.blueGlow,
                      backgroundColor: AppColors.bgDeep,
                      onRefresh: () => context.read<ProjectsCubit>().refresh(),
                      child: ListView.builder(
                        padding: const EdgeInsets.fromLTRB(22, 0, 22, 24),
                        itemCount: projects.length,
                        itemBuilder: (context, index) {
                          final project = projects[index];
                          return ProjectCard(
                            project: project,
                            onTap: () => Navigator.of(context).pushNamed(
                              Routes.projectDetails,
                              arguments: project,
                            ),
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
    );
  }
}
