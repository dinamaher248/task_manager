import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/colors.dart';
import '../../../../core/widgets/ambient_background.dart';
import '../../../../core/widgets/sol_logo.dart';
import '../../../auth/presentation/cubit/auth_cubit.dart';
import '../../../home_/presentation/pages/home_view.dart';
import '../../../login/presentation/pages/login_page.dart';

/// Checks for a cached session and auto-navigates to Home or Login.
class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    testApi();
    _checkAuth();
  }


void testApi() async {
  try {
    final response = await Dio().get(
      'https://jsonplaceholder.typicode.com/posts/1',
    );

    print('SUCCESS');
    print(response.data);
  } catch (e) {
    print('ERROR');
    print(e);
  }
}
  /// `checkAuthStatus()` only reads SharedPreferences, so it resolves in a
  /// few milliseconds — too fast to actually see the splash screen render
  /// before it navigates away. We pair it with a minimum visible delay so
  /// the splash (and its loading spinner) always shows for a moment instead
  /// of looking like it never ran.
  Future<void> _checkAuth() async {
    await Future.delayed(const Duration(milliseconds: 900));
    if (!mounted) return;
    await context.read<AuthCubit>().checkAuthStatus();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.voidBg,
      body: AmbientBackground(
        child: BlocListener<AuthCubit, AuthState>(
          listener: (context, state) {
            if (state is AuthAuthenticated) {
              Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(builder: (_) => const HomeView()),
                (route) => false,
              );
            } else if (state is AuthUnauthenticated) {
              Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(builder: (_) => const LoginView()),
                (route) => false,
              );
            }
          },
          child: const Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SolLogo(fontSize: 30),
                SizedBox(height: 18),
                CircularProgressIndicator(color: AppColors.blueGlow, strokeWidth: 2.2),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
