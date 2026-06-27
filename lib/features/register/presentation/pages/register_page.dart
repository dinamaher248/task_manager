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
import '../../../../core/widgets/sol_text_field.dart';
import '../../../auth/presentation/cubit/auth_cubit.dart';
import '../../../home_/presentation/pages/home_view.dart';
import '../cubit/register_cubit.dart';
import '../widgets/password_meter.dart';

class RegisterView extends StatelessWidget {
  const RegisterView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<RegisterCubit>(),
      child: const _RegisterBody(),
    );
  }
}

class _RegisterBody extends StatefulWidget {
  const _RegisterBody();

  @override
  State<_RegisterBody> createState() => _RegisterBodyState();
}

class _RegisterBodyState extends State<_RegisterBody> {
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.voidBg,
      body: AmbientBackground(
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
            child: BlocConsumer<RegisterCubit, RegisterState>(
              listener: (context, state) {
                if (state.status == RegisterStatus.success &&
                    state.user != null) {
                  context.read<AuthCubit>().setAuthenticated(state.user!);
                  Navigator.of(context).pushAndRemoveUntil(
                    MaterialPageRoute(builder: (_) => const HomeView()),
                    (route) => false,
                  );
                }
              },
              builder: (context, state) {
                final cubit = context.read<RegisterCubit>();
                return Column(
                  children: [
                    Row(
                      children: [
                        IconButton(
                          onPressed: () => Navigator.of(context).maybePop(),
                          icon: Icon(
                            Icons.arrow_back_ios_new,
                            color: AppColors.white70,
                            size: 18,
                          ),
                        ),
                      ],
                    ),
                    Text('JOIN TASKFLOW', style: AppTypography.mono()),
                    const SizedBox(height: 10),
                    ShaderMask(
                      shaderCallback: (rect) =>
                          AppColors.headlineGradient.createShader(rect),
                      child: Text(
                        'Join The Next Generation\nOf Productive Teams',
                        textAlign: TextAlign.center,
                        style: AppTypography.display(size: 24),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Connect, collaborate, and stay on top of every project and task.',
                      textAlign: TextAlign.center,
                      style: AppTypography.body(color: AppColors.white70),
                    ),
                    const SizedBox(height: 28),
                    GlassCard(
                      child: Form(
                        key: _formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              'CREATE YOUR ACCOUNT',
                              style: AppTypography.mono(),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Build Your TaskFlow Profile',
                              style: AppTypography.display(size: 22),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              'It only takes a minute to start collaborating.',
                              style: AppTypography.body(
                                color: AppColors.white50,
                              ),
                            ),
                            const SizedBox(height: 24),
                            SolTextField(
                              controller: cubit.fullNameController,
                              label: 'Full name',
                              icon: FontAwesomeIcons.user,
                              validator: (v) => Validators.required(
                                v,
                                fieldName: 'Full name',
                              ),
                            ),
                            const SizedBox(height: 16),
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
                              onChanged: cubit.onPasswordChanged,
                              validator: Validators.password,
                            ),
                            const SizedBox(height: 10),
                            PasswordMeter(strength: state.passwordStrength),
                            const SizedBox(height: 16),
                            SolTextField(
                              controller: cubit.confirmPasswordController,
                              label: 'Confirm password',
                              icon: FontAwesomeIcons.lock,
                              obscureText: state.obscureConfirmPassword,
                              onToggleObscure:
                                  cubit.toggleObscureConfirmPassword,
                              onChanged: cubit.onConfirmPasswordChanged,
                              errorText: state.passwordMismatchError,
                            ),
                            if (state.errorMessage != null) ...[
                              const SizedBox(height: 10),
                              Text(
                                state.errorMessage!,
                                style: const TextStyle(
                                  color: AppColors.danger,
                                  fontSize: 12.5,
                                ),
                              ),
                            ],
                            const SizedBox(height: 18),
                            GradientButton(
                              label: 'Create My Account',
                              height: 56,
                              isLoading: state.status == RegisterStatus.loading,
                              onPressed: () {
                                if (_formKey.currentState?.validate() ??
                                    false) {
                                  cubit.register();
                                }
                              },
                            ),
                            const SizedBox(height: 18),
                            Center(
                              child: GestureDetector(
                                onTap: () => Navigator.of(context).maybePop(),
                                child: Text.rich(
                                  TextSpan(
                                    style: AppTypography.body(
                                      size: 14,
                                      color: AppColors.white50,
                                    ),
                                    children: const [
                                      TextSpan(
                                        text: 'Already have an account? ',
                                      ),
                                      TextSpan(
                                        text: 'Log in',
                                        style: TextStyle(
                                          color: AppColors.blueGlow,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
