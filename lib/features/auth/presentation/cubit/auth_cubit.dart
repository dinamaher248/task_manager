import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

import '../../domain/entities/user_entity.dart';
import '../../domain/usecases/get_cached_user_usecase.dart';
import '../../domain/usecases/logout_usecase.dart';

part 'auth_state.dart';

/// App-wide session cubit. Provided once, above [MaterialApp], so any
/// screen (Splash, Profile, ...) can read the current session and react to
/// logout.
class AuthCubit extends Cubit<AuthState> {
  final GetCachedUserUseCase getCachedUserUseCase;
  final LogoutUseCase logoutUseCase;

  AuthCubit({
    required this.getCachedUserUseCase,
    required this.logoutUseCase,
  }) : super(const AuthInitial());

  Future<void> checkAuthStatus() async {
    final user = await getCachedUserUseCase();
    if (user != null) {
      emit(AuthAuthenticated(user));
    } else {
      emit(const AuthUnauthenticated());
    }
  }

  /// Called right after a successful login/register so the rest of the app
  /// immediately reflects the new session.
  void setAuthenticated(UserEntity user) => emit(AuthAuthenticated(user));

  Future<void> logout() async {
    await logoutUseCase();
    emit(const AuthUnauthenticated());
  }
}
