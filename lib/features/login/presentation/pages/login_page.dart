import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../../../core/di/injection_container.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/theme/typography.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/ambient_background.dart';
import '../../../../core/widgets/glass_card.dart';
import '../../../../core/widgets/gradient_button.dart';
import '../../../../core/widgets/sol_logo.dart';
import '../../../../core/widgets/sol_text_field.dart';
import '../../../auth/presentation/cubit/auth_cubit.dart';
import '../../../home_/presentation/pages/home_view.dart';
import '../../../register/presentation/pages/register_page.dart';
import '../cubit/login_cubit.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<LoginCubit>(),
      child: const _LoginBody(),
    );
  }
}

class _LoginBody extends StatefulWidget {
  const _LoginBody();

  @override
  State<_LoginBody> createState() => _LoginBodyState();
}

class _LoginBodyState extends State<_LoginBody> {
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.voidBg,
      body: AmbientBackground(
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 32),
              child: BlocConsumer<LoginCubit, LoginState>(
                listener: (context, state) {
                  if (state.status == LoginStatus.success && state.user != null) {
                    context.read<AuthCubit>().setAuthenticated(state.user!);
                    Navigator.of(context).pushAndRemoveUntil(
                      MaterialPageRoute(builder: (_) => const HomeView()),
                      (route) => false,
                    );
                  }
                },
                builder: (context, state) {
                  final cubit = context.read<LoginCubit>();
                  return GlassCard(
                    child: Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const SolLogo(),
                          const SizedBox(height: 22),
                          Text('MEMBER SIGN IN', style: AppTypography.mono()),
                          const SizedBox(height: 10),
                          ShaderMask(
                            shaderCallback: (rect) =>
                                AppColors.headlineGradient.createShader(rect),
                            child: Text('Welcome Back', style: AppTypography.display(size: 28)),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            "Sign in to keep building what's next.",
                            style: AppTypography.body(color: AppColors.white50),
                          ),
                          const SizedBox(height: 28),
                          SolTextField(
                            controller: cubit.emailController,
                            label: 'Email address',
                            icon: FontAwesomeIcons.envelope,
                            keyboardType: TextInputType.emailAddress,
                            validator: Validators.email,
                          ),
                          const SizedBox(height: 16),
                          SolTextField(
                            controller: cubit.passwordController,
                            label: 'Password',
                            icon: FontAwesomeIcons.lock,
                            obscureText: state.obscurePassword,
                            onToggleObscure: cubit.toggleObscurePassword,
                            validator: Validators.password,
                          ),
                          if (state.status == LoginStatus.failure && state.errorMessage != null) ...[
                            const SizedBox(height: 8),
                            Text(
                              state.errorMessage!,
                              style: const TextStyle(color: AppColors.danger, fontSize: 12.5),
                            ),
                          ],
                          const SizedBox(height: 6),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  SizedBox(
                                    width: 22,
                                    height: 22,
                                    child: Checkbox(
                                      value: state.rememberMe,
                                      onChanged: (v) => cubit.toggleRememberMe(v ?? false),
                                    ),
                                  ),
                                  const SizedBox(width: 6),
                                  Text(
                                    'Remember me',
                                    style: AppTypography.body(size: 13.5, color: AppColors.white50),
                                  ),
                                ],
                              ),
                              TextButton(
                                onPressed: () {},
                                child: const Text('Forgot password?'),
                              ),
                            ],
                          ),
                          const SizedBox(height: 18),
                          GradientButton(
                            label: 'Login',
                            isLoading: state.status == LoginStatus.loading,
                            onPressed: () {
                              if (_formKey.currentState?.validate() ?? false) {
                                cubit.login();
                              }
                            },
                          ),
                          const SizedBox(height: 22),
                          _divider(),
                          const SizedBox(height: 18),
                          Row(
                            children: [
                              Expanded(child: _socialButton(FontAwesomeIcons.google, 'Google')),
                              const SizedBox(width: 12),
                              Expanded(child: _socialButton(FontAwesomeIcons.apple, 'Apple')),
                            ],
                          ),
                          const SizedBox(height: 24),
                          Center(
                            child: Wrap(
                              children: [
                                Text(
                                  "Don't have an account? ",
                                  style: AppTypography.body(size: 14, color: AppColors.white50),
                                ),
                                GestureDetector(
                                  onTap: () => Navigator.of(context).push(
                                    MaterialPageRoute(builder: (_) => const RegisterView()),
                                  ),
                                  child: ShaderMask(
                                    shaderCallback: (rect) =>
                                        AppColors.ctaGradient.createShader(rect),
                                    child: const Text(
                                      'Join TaskFlow',
                                      style: TextStyle(fontWeight: FontWeight.w700, color: Colors.white),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _divider() {
    return Row(
      children: [
        Expanded(child: Divider(color: AppColors.white30)),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Text('OR', style: AppTypography.mono(size: 11, color: AppColors.white30)),
        ),
        Expanded(child: Divider(color: AppColors.white30)),
      ],
    );
  }

  Widget _socialButton(FaIconData icon, String label) {
    return Container(
      height: 50,
      decoration: BoxDecoration(
        color: AppColors.glassBgStrong,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.glassBorder),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          FaIcon(icon, size: 15, color: AppColors.white70),
          const SizedBox(width: 8),
          Text(label, style: AppTypography.body(size: 14, weight: FontWeight.w500, color: AppColors.white70)),
        ],
      ),
    );
  }
}
