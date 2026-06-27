import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../theme/colors.dart';
import '../theme/typography.dart';

/// Generic empty-state placeholder, used by the Projects list and the
/// Tasks list when there is nothing to show yet.
class EmptyStateWidget extends StatelessWidget {
  final String title;
  final String message;
  final FaIconData icon;

  const EmptyStateWidget({
    super.key,
    required this.title,
    required this.message,
    this.icon = FontAwesomeIcons.boxOpen,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.05),
                border: Border.all(color: AppColors.fieldBorder),
              ),
              child: Center(child: FaIcon(icon, size: 22, color: AppColors.white30)),
            ),
            const SizedBox(height: 18),
            Text(title, style: AppTypography.display(size: 18)),
            const SizedBox(height: 8),
            Text(
              message,
              textAlign: TextAlign.center,
              style: AppTypography.body(color: AppColors.white50),
            ),
          ],
        ),
      ),
    );
  }
}
