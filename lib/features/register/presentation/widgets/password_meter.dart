import 'package:flutter/material.dart';

import '../../../../core/theme/colors.dart';

/// Re-creates the `.pw-meter` four-segment password strength bar.
class PasswordMeter extends StatelessWidget {
  final int strength; // 0..4
  const PasswordMeter({super.key, required this.strength});

  Color _colorFor(int index) {
    if (strength == 0) return Colors.white.withOpacity(0.1);
    if (strength == 1) return index < 1 ? AppColors.danger : Colors.white.withOpacity(0.1);
    if (strength == 2) return index < 2 ? const Color(0xFFFFB84F) : Colors.white.withOpacity(0.1);
    if (strength == 3) return index < 3 ? AppColors.blueGlow : Colors.white.withOpacity(0.1);
    return AppColors.purple500;
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(4, (i) {
        return Expanded(
          child: Container(
            margin: EdgeInsets.only(right: i == 3 ? 0 : 4),
            height: 3,
            decoration: BoxDecoration(
              color: _colorFor(i),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
        );
      }),
    );
  }
}
