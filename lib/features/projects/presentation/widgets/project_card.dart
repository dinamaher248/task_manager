import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../../../core/theme/colors.dart';
import '../../../../core/theme/typography.dart';
import '../../../../core/widgets/glass_card.dart';
import '../../../../core/widgets/status_pill.dart';
import '../../domain/entities/project_entity.dart';

class ProjectCard extends StatelessWidget {
  final ProjectEntity project;
  final VoidCallback onTap;

  const ProjectCard({super.key, required this.project, required this.onTap});

  Color get _statusColor {
    switch (project.status) {
      case ProjectStatus.active:
        return AppColors.blueGlow;
      case ProjectStatus.completed:
        return const Color(0xFF38EF7D);
      case ProjectStatus.onHold:
        return const Color(0xFFFFB84F);
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.only(bottom: 14),
        child: GlassCard(
          radius: 20,
          padding: const EdgeInsets.all(18),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(project.title, style: AppTypography.display(size: 16)),
                    const SizedBox(height: 6),
                    Text(
                      project.description,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: AppTypography.body(size: 13, color: AppColors.white50),
                    ),
                    const SizedBox(height: 12),
                    StatusPill(label: project.status.label, color: _statusColor),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              FaIcon(FontAwesomeIcons.chevronRight, size: 13, color: AppColors.white30),
            ],
          ),
        ),
      ),
    );
  }
}
