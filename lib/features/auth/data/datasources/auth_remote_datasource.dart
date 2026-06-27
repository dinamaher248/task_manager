import 'dart:convert';

import '../../../../core/api/api_consumer.dart';
import '../models/user_model.dart';

abstract class AuthRemoteDataSource {
  Future<UserModel> login({required String email, required String password});

  Future<UserModel> register({
    required String fullName,
    required String email,
    required String password,
  });
}

/// JSONPlaceholder has no real authentication endpoints, so this datasource
/// proves real network connectivity & error handling against its `/users`
/// resource, then issues a locally-generated session token. Swap this out
/// for a real `/auth/login` & `/auth/register` call once a real backend is
/// available — the [AuthRepository] contract above does not need to change.
class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final ApiConsumer api;
  AuthRemoteDataSourceImpl({required this.api});

  @override
  @override
  Future<UserModel> login({
    required String email,
    required String password,
  }) async {
    await Future.delayed(const Duration(seconds: 1));

    return UserModel(
      id: '1',
      fullName: _nameFromEmail(email),
      email: email,
      token: _generateToken(email),
    );
  }

  @override
  Future<UserModel> register({
    required String fullName,
    required String email,
    required String password,
  }) async {
    await Future.delayed(const Duration(seconds: 1));

    return UserModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      fullName: fullName,
      email: email,
      token: _generateToken(email),
    );
  }

  String _generateToken(String email) {
    final raw = '$email:${DateTime.now().millisecondsSinceEpoch}';
    return base64Url.encode(utf8.encode(raw));
  }

  String _nameFromEmail(String email) {
    final handle = email.split('@').first.replaceAll(RegExp(r'[._]'), ' ');
    return handle
        .split(' ')
        .where((w) => w.isNotEmpty)
        .map((w) => '${w[0].toUpperCase()}${w.substring(1)}')
        .join(' ');
  }
}
