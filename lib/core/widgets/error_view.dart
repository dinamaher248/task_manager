import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../theme/colors.dart';
import '../theme/typography.dart';
import 'gradient_button.dart';

/// Generic error state with a retry action. Used whenever a Cubit emits an
/// error state after a failed API call.
class ErrorView extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;

  const ErrorView({super.key, required this.message, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            FaIcon(
              FontAwesomeIcons.triangleExclamation,
              size: 30,
              color: AppColors.danger.withOpacity(0.85),
            ),
            const SizedBox(height: 14),
            Text('Something went wrong', style: AppTypography.display(size: 17)),
            const SizedBox(height: 6),
            Text(
              message,
              textAlign: TextAlign.center,
              style: AppTypography.body(color: AppColors.white50),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: 160,
              child: GradientButton(label: 'Retry', onPressed: onRetry, height: 46),
            ),
          ],
        ),
      ),
    );
  }
}
