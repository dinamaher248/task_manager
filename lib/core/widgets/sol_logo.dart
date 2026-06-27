import 'package:flutter/material.dart';

import '../theme/colors.dart';

/// Re-creates the `.logo` mark — "SOL" wordmark with a glowing accent dot.
class SolLogo extends StatelessWidget {
  final double fontSize;
  const SolLogo({super.key, this.fontSize = 22});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          'TaskFlow',
          style: TextStyle(
            fontSize: fontSize,
            fontWeight: FontWeight.w700,
            letterSpacing: 1.2,
            color: AppColors.white,
          ),
        ),
        const SizedBox(width: 6),
        Container(
          width: 7,
          height: 7,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.blueGlow,
            boxShadow: [
              BoxShadow(color: AppColors.blueGlow.withOpacity(0.8), blurRadius: 8),
            ],
          ),
        ),
      ],
    );
  }
}
