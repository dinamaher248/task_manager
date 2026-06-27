import 'package:flutter/material.dart';

import '../../../../core/theme/colors.dart';
import '../../../../core/theme/typography.dart';
import '../../../../core/widgets/glass_card.dart';
import '../../../auth/domain/entities/user_entity.dart';

class ProfileCardWidget extends StatelessWidget {
  final UserEntity? user;

  const ProfileCardWidget({super.key, this.user});

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: AppColors.ctaGradient,
                ),
                child: Center(
                  child: Text(
                    _initials(user?.fullName ?? '?'),
                    style: const TextStyle(
                      color: Color(0xFF08060F),
                      fontWeight: FontWeight.w700,
                      fontSize: 20,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      user?.fullName ?? 'Guest creator',
                      style: AppTypography.display(size: 17),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      user?.email ?? '—',
                      style: AppTypography.body(
                        size: 13,
                        color: AppColors.white50,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  String _initials(String name) {
    final parts = name.trim().split(' ').where((p) => p.isNotEmpty).toList();
    if (parts.isEmpty) return '?';
    if (parts.length == 1) return parts.first[0].toUpperCase();
    return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
  }
}
