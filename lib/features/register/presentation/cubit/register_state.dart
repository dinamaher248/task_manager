part of 'register_cubit.dart';

enum RegisterStatus { initial, loading, success, failure }

class RegisterState extends Equatable {
  final RegisterStatus status;
  final bool obscurePassword;
  final bool obscureConfirmPassword;
  final int passwordStrength;
  final String? passwordMismatchError;
  final UserEntity? user;
  final String? errorMessage;

  const RegisterState({
    this.status = RegisterStatus.initial,
    this.obscurePassword = true,
    this.obscureConfirmPassword = true,
    this.passwordStrength = 0,
    this.passwordMismatchError,
    this.user,
    this.errorMessage,
  });

  RegisterState copyWith({
    RegisterStatus? status,
    bool? obscurePassword,
    bool? obscureConfirmPassword,
    int? passwordStrength,
    String? passwordMismatchError,
    UserEntity? user,
    String? errorMessage,
  }) {
    return RegisterState(
      status: status ?? this.status,
      obscurePassword: obscurePassword ?? this.obscurePassword,
      obscureConfirmPassword: obscureConfirmPassword ?? this.obscureConfirmPassword,
      passwordStrength: passwordStrength ?? this.passwordStrength,
      passwordMismatchError: passwordMismatchError ?? this.passwordMismatchError,
      user: user ?? this.user,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [
        status,
        obscurePassword,
        obscureConfirmPassword,
        passwordStrength,
        passwordMismatchError,
        user,
        errorMessage,
      ];
}
