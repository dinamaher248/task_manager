import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/di/injection_container.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/theme/typography.dart';
import '../../../../core/widgets/ambient_background.dart';
import '../../../../core/widgets/glass_card.dart';
import '../../../auth/presentation/cubit/auth_cubit.dart';
import '../../../home_/presentation/pages/home_view.dart';
import '../cubit/register_cubit.dart';
import '../widgets/register_form_widget.dart';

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
            child: BlocListener<RegisterCubit, RegisterState>(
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
              child: Column(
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
                    child: RegisterFormWidget(formKey: _formKey),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
