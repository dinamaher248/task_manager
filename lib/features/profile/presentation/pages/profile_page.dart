import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/colors.dart';
import '../../../../core/theme/typography.dart';
import '../../../../core/widgets/ambient_background.dart';
import '../../../../core/widgets/gradient_button.dart';
import '../../../auth/presentation/cubit/auth_cubit.dart';
import '../../../login/presentation/pages/login_page.dart';
import '../widgets/profile_card_widget.dart';

/// Profile / Settings screen.
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.voidBg,
      body: AmbientBackground(
        child: SafeArea(
          child: BlocConsumer<AuthCubit, AuthState>(
            listener: (context, state) {
              if (state is AuthUnauthenticated) {
                Navigator.of(context).pushAndRemoveUntil(
                  MaterialPageRoute(builder: (_) => const LoginView()),
                  (route) => false,
                );
              }
            },
            builder: (context, state) {
              final user = state is AuthAuthenticated ? state.user : null;

              return SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(22, 30, 22, 30),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('PROFILE', style: AppTypography.mono()),
                    const SizedBox(height: 10),
                    ShaderMask(
                      shaderCallback: (rect) =>
                          AppColors.headlineGradient.createShader(rect),
                      child: Text(
                        'Your Account',
                        style: AppTypography.display(size: 24),
                      ),
                    ),
                    const SizedBox(height: 26),
                    ProfileCardWidget(user: user),
                    const SizedBox(height: 26),
                    GradientButton(
                      label: 'Log out',
                      onPressed: () => _confirmLogout(context),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  void _confirmLogout(BuildContext context) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: AppColors.bgDeep,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        title: Text('Log out?', style: AppTypography.display(size: 18)),
        content: Text(
          "You'll need to sign in again to access your projects.",
          style: AppTypography.body(color: AppColors.white50),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(dialogContext).pop();
              context.read<AuthCubit>().logout();
            },
            child: const Text(
              'Log out',
              style: TextStyle(color: AppColors.danger),
            ),
          ),
        ],
      ),
    );
  }
}
