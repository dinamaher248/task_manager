import 'dart:ui';
import 'package:flutter/material.dart';

import '../theme/colors.dart';

/// Re-creates the `.card` glass panel: blurred glass, soft border, deep shadow.
class GlassCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final double radius;

  const GlassCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(28),
    this.radius = 28,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 24, sigmaY: 24),
        child: Container(
          padding: padding,
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(radius),
            border: Border.all(color: AppColors.border),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.55),
                blurRadius: 60,
                offset: const Offset(0, 30),
              ),
              BoxShadow(
                color: AppColors.purple500.withOpacity(0.25),
                blurRadius: 90,
                spreadRadius: -20,
              ),
            ],
          ),
          child: child,
        ),
      ),
    );
  }
}
