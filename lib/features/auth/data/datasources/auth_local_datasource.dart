import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/user_model.dart';

/// Caches the session locally (SharedPreferences) so the app can:
///  - auto-navigate to Home on launch if already logged in
///  - attach the bearer token to outgoing requests via [AuthInterceptor]
abstract class AuthLocalDataSource {
  Future<void> cacheUser(UserModel user);
  Future<UserModel?> getCachedUser();
  Future<String?> getToken();
  Future<void> clear();
}

class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  static const _userKey = 'cached_user';

  final SharedPreferences prefs;
  AuthLocalDataSourceImpl({required this.prefs});

  @override
  Future<void> cacheUser(UserModel user) async {
    await prefs.setString(_userKey, jsonEncode(user.toJson()));
  }

  @override
  Future<UserModel?> getCachedUser() async {
    final raw = prefs.getString(_userKey);
    if (raw == null) return null;
    return UserModel.fromJson(jsonDecode(raw) as Map<String, dynamic>);
  }

  @override
  Future<String?> getToken() async {
    final user = await getCachedUser();
    return user?.token;
  }

  @override
  Future<void> clear() async {
    await prefs.remove(_userKey);
  }
}
