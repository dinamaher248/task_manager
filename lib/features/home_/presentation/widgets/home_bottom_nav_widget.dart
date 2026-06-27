import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../../../core/theme/colors.dart';
import '../../../../core/theme/typography.dart';

class HomeBottomNavWidget extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onIndexChanged;

  const HomeBottomNavWidget({
    super.key,
    required this.currentIndex,
    required this.onIndexChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.bgDeep,
        border: Border(top: BorderSide(color: AppColors.fieldBorder)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _navItem(icon: FontAwesomeIcons.diagramProject, label: 'Projects', index: 0),
              _navItem(icon: FontAwesomeIcons.user, label: 'Profile', index: 1),
            ],
          ),
        ),
      ),
    );
  }

  Widget _navItem({required FaIconData icon, required String label, required int index}) {
    final selected = currentIndex == index;
    final color = selected ? AppColors.blueGlow : AppColors.white30;
    return GestureDetector(
      onTap: () => onIndexChanged(index),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          FaIcon(icon, size: 18, color: color),
          const SizedBox(height: 4),
          Text(label, style: AppTypography.mono(size: 10, color: color, letterSpacing: 0.4)),
        ],
      ),
    );
  }
}
