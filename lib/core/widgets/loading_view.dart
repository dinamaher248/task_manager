import 'package:flutter/material.dart';

import '../theme/colors.dart';

/// Generic centered loading spinner, styled to match the SOL palette.
class LoadingView extends StatelessWidget {
  const LoadingView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: CircularProgressIndicator(color: AppColors.blueGlow, strokeWidth: 2.4),
    );
  }
}
