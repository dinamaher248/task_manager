import 'package:flutter/material.dart';

import '../../../../core/theme/colors.dart';
import '../../../../core/theme/typography.dart';
import '../../../../core/widgets/sol_logo.dart';

class ProjectsHeaderWidget extends StatelessWidget {
  const ProjectsHeaderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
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
      ],
    );
  }
}
