part of 'login_cubit.dart';

enum LoginStatus { initial, loading, success, failure }

/// Single-state form pattern: one Equatable state object carrying both the
/// submit status and the ephemeral UI flags (visibility toggle, remember
/// me), instead of a separate sealed class per status. This keeps toggles
/// re-renderable through the same Cubit without losing the rest of the
/// form's data.
class LoginState extends Equatable {
  final LoginStatus status;
  final bool obscurePassword;
  final bool rememberMe;
  final UserEntity? user;
  final String? errorMessage;

  const LoginState({
    this.status = LoginStatus.initial,
    this.obscurePassword = true,
    this.rememberMe = false,
    this.user,
    this.errorMessage,
  });

  LoginState copyWith({
    LoginStatus? status,
    bool? obscurePassword,
    bool? rememberMe,
    UserEntity? user,
    String? errorMessage,
  }) {
    return LoginState(
      status: status ?? this.status,
      obscurePassword: obscurePassword ?? this.obscurePassword,
      rememberMe: rememberMe ?? this.rememberMe,
      user: user ?? this.user,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, obscurePassword, rememberMe, user, errorMessage];
}
