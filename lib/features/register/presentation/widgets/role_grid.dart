import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../../../core/theme/colors.dart';
import '../../../../core/theme/typography.dart';
import '../../data/models/creator_role.dart';

/// Re-creates the `.role-grid` / `.role-card` selectable role tiles.
class RoleGrid extends StatelessWidget {
  final CreatorRole? selected;
  final ValueChanged<CreatorRole> onSelect;

  const RoleGrid({super.key, required this.selected, required this.onSelect});

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: 3,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      childAspectRatio: 0.65,
      children: CreatorRole.values.map((role) {
        final isSelected = role == selected;
        return GestureDetector(
          onTap: () => onSelect(role),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              color: Colors.white.withValues(alpha: 0.03),
              border: Border.all(
                color: isSelected ? AppColors.blueGlow : AppColors.fieldBorder,
                width: isSelected ? 1.4 : 1,
              ),
              boxShadow: isSelected
                  ? [
                      BoxShadow(
                        color: AppColors.purple500.withValues(alpha: 0.35),
                        blurRadius: 18,
                      ),
                    ]
                  : null,
            ),
            child: Stack(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Container(
                      width: 34,
                      height: 34,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        gradient: isSelected ? AppColors.ctaGradient : null,
                        color: isSelected
                            ? null
                            : Colors.white.withValues(alpha: 0.06),
                      ),
                      child: Center(
                        child: FaIcon(
                          role.icon,
                          size: 14,
                          color: isSelected
                              ? const Color(0xFF08060F)
                              : AppColors.white70,
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      role.labelText,
                      style: AppTypography.body(
                        size: 10,
                        weight: FontWeight.w600,
                        color: AppColors.white,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      role.description,
                      style: AppTypography.body(
                        size: 10.5,
                        color: AppColors.white30,
                      ),
                    ),
                  ],
                ),
                if (isSelected)
                  Positioned(
                    top: 0,
                    right: 0,
                    child: Container(
                      width: 16,
                      height: 16,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: AppColors.ctaGradient,
                      ),
                      child: const Center(
                        child: FaIcon(
                          FontAwesomeIcons.check,
                          size: 8,
                          color: Color(0xFF08060F),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }
}
