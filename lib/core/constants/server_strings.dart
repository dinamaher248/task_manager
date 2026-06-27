/// API Endpoint Strings
///
/// These map onto JSONPlaceholder's generic resources, repurposed for the
/// SOL Task Manager domain:
///   /users              -> looked up during login / created on register
///   /posts               -> projects
///   /posts/{id}/comments -> tasks belonging to a project
class ServerStrings {
  ServerStrings._();

  static const String users = '/users';
  static const String projects = '/posts';

  static String tasksForProject(int projectId) => '/posts/$projectId/comments';
}
