import 'package:flutter/material.dart';

import '../theme/colors.dart';

/// Re-creates the `.backdrop` radial-gradient ambience from the web design,
/// shared by Login / Register / Home / Profile / Project Details.
class AmbientBackground extends StatelessWidget {
  final Widget child;
  const AmbientBackground({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                AppColors.purple900,
                AppColors.bgDeep,
                AppColors.voidBg,
              ],
              stops: [0.0, 0.45, 1.0],
            ),
          ),
        ),
        Positioned(
          top: -120,
          left: -80,
          child: _glow(360, AppColors.purple500.withOpacity(0.30)),
        ),
        Positioned(
          bottom: -100,
          right: -100,
          child: _glow(320, AppColors.blueGlow.withOpacity(0.18)),
        ),
        child,
      ],
    );
  }

  Widget _glow(double size, Color color) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(colors: [color, Colors.transparent]),
      ),
    );
  }
}
