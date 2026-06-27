/// Application Configuration
class AppConfig {
  AppConfig._();

  static const String appName = 'SOL';
  static const String appVersion = '1.0.0';
  static const String buildNumber = '1';

  // Environment
  static const bool isProduction = false;
  static const bool enableLogging = true;

  /// API Configuration
  ///
  /// NOTE: This task-manager build is wired to https://jsonplaceholder.typicode.com
  /// as the required mock REST API (per the assignment brief). See
  /// `features/projects` and `features/tasks` datasources for how the
  /// generic `/posts` and `/comments` resources are mapped into SOL
  /// projects & tasks, and `features/auth` for how `/users` is used to
  /// simulate a login/registration flow on a backend that has no real auth.
  static String get baseUrl => 'https://jsonplaceholder.typicode.com';
}
