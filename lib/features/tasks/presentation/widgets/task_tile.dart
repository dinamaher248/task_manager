import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../../../core/theme/colors.dart';
import '../../../../core/theme/typography.dart';
import '../../../../core/widgets/glass_card.dart';
import '../../../../core/widgets/status_pill.dart';
import '../../domain/entities/task_entity.dart';

class TaskTile extends StatelessWidget {
  final TaskEntity task;
  final VoidCallback onToggleDone;

  const TaskTile({super.key, required this.task, required this.onToggleDone});

  bool get _isDone => task.status == TaskStatus.done;

  Color get _statusColor {
    switch (task.status) {
      case TaskStatus.pending:
        return AppColors.white50;
      case TaskStatus.inProgress:
        return AppColors.blueGlow;
      case TaskStatus.done:
        return const Color(0xFF38EF7D);
    }
  }

  Color get _priorityColor {
    switch (task.priority) {
      case TaskPriority.low:
        return AppColors.white50;
      case TaskPriority.medium:
        return const Color(0xFFFFB84F);
      case TaskPriority.high:
        return AppColors.danger;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: GlassCard(
        radius: 18,
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            GestureDetector(
              onTap: onToggleDone,
              child: Container(
                width: 24,
                height: 24,
                margin: const EdgeInsets.only(top: 2),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: _isDone ? AppColors.ctaGradient : null,
                  color: _isDone ? null : Colors.white.withOpacity(0.05),
                  border: Border.all(color: _isDone ? Colors.transparent : AppColors.fieldBorder),
                ),
                child: _isDone
                    ? const Center(
                        child: FaIcon(FontAwesomeIcons.check, size: 11, color: Color(0xFF08060F)),
                      )
                    : null,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    task.title,
                    style: AppTypography.body(
                      size: 14.5,
                      weight: FontWeight.w600,
                      color: _isDone ? AppColors.white30 : AppColors.white,
                    ).copyWith(decoration: _isDone ? TextDecoration.lineThrough : null),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    task.description,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.body(size: 12.5, color: AppColors.white30),
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    children: [
                      StatusPill(label: task.status.label, color: _statusColor),
                      StatusPill(label: '${task.priority.label} priority', color: _priorityColor),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
