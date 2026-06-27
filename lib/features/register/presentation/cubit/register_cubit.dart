import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

import '../../../auth/domain/entities/user_entity.dart';
import '../../../auth/domain/usecases/register_usecase.dart';

part 'register_state.dart';

class RegisterCubit extends Cubit<RegisterState> {
  final RegisterUseCase registerUseCase;

  RegisterCubit({required this.registerUseCase}) : super(const RegisterState());

  final fullNameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  final phoneController = TextEditingController();

  void toggleObscurePassword() {
    emit(state.copyWith(obscurePassword: !state.obscurePassword));
  }

  void toggleObscureConfirmPassword() {
    emit(state.copyWith(obscureConfirmPassword: !state.obscureConfirmPassword));
  }

  void onConfirmPasswordChanged(String value) {
    if (state.passwordMismatchError != null) {
      emit(state.copyWith(passwordMismatchError: null));
    }
  }

  /// Mirrors the web `.pw-meter` strength scoring (0..4).
  void onPasswordChanged(String value) {
    int score = 0;
    if (value.length >= 8) score++;
    if (RegExp(r'[A-Z]').hasMatch(value) && RegExp(r'[a-z]').hasMatch(value)) score++;
    if (RegExp(r'\d').hasMatch(value)) score++;
    if (RegExp(r'[^A-Za-z0-9]').hasMatch(value)) score++;
    emit(state.copyWith(
      passwordStrength: value.isEmpty ? 0 : score.clamp(1, 4),
      passwordMismatchError: null,
    ));
  }

  Future<void> register() async {
    // Clear mismatch error on submit if exists and now match, or just before we validate
    emit(state.copyWith(passwordMismatchError: null));

    if (passwordController.text.isEmpty ||
        passwordController.text != confirmPasswordController.text) {
      emit(RegisterState(
        obscurePassword: state.obscurePassword,
        obscureConfirmPassword: state.obscureConfirmPassword,
        passwordStrength: state.passwordStrength,
        passwordMismatchError: "Passwords don't match yet.",
      ));
      return;
    }

    emit(RegisterState(
      status: RegisterStatus.loading,
      obscurePassword: state.obscurePassword,
      obscureConfirmPassword: state.obscureConfirmPassword,
      passwordStrength: state.passwordStrength,
    ));

    final result = await registerUseCase(
      fullName: fullNameController.text.trim(),
      email: emailController.text.trim(),
      password: passwordController.text,
    );

    result.fold(
      (failure) => emit(state.copyWith(status: RegisterStatus.failure, errorMessage: failure.message)),
      (user) => emit(state.copyWith(status: RegisterStatus.success, user: user)),
    );
  }

  @override
  Future<void> close() {
    fullNameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    phoneController.dispose();
    return super.close();
  }
}
