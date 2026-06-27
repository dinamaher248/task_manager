import 'package:flutter/material.dart';

import '../../features/home_/presentation/pages/home_view.dart';
import '../../features/login/presentation/pages/login_page.dart';
import '../../features/profile/presentation/pages/profile_page.dart';
import '../../features/register/presentation/pages/register_page.dart';
import '../../features/splash/presentation/pages/splash_page.dart';
import '../../features/auth/presentation/cubit/auth_cubit.dart';
import '../../core/di/injection_container.dart' as di;
import '../../features/tasks/presentation/pages/project_details_page.dart';
import '../../features/projects/domain/entities/project_entity.dart';
import 'routes.dart';

/// Application Router
class AppRouter {
  AppRouter._();

  static Route<dynamic> generateRoute(RouteSettings settings) {
    final authCubit = di.sl<AuthCubit>();
    final isAuthenticated = authCubit.state is AuthAuthenticated;
    
    final protectedRoutes = [Routes.home, Routes.profile, Routes.projectDetails];
    if (protectedRoutes.contains(settings.name) && !isAuthenticated) {
      return _buildRoute(const LoginView(), const RouteSettings(name: Routes.login));
    }

    switch (settings.name) {
      case Routes.splash:
        return _buildRoute(const SplashPage(), settings);
      case Routes.login:
        return _buildRoute(const LoginView(), settings);
      case Routes.register:
        return _buildRoute(const RegisterView(), settings);
      case Routes.home:
        return _buildRoute(const HomeView(), settings);
      case Routes.profile:
        return _buildRoute(const ProfilePage(), settings);
      case Routes.projectDetails:
        if (settings.arguments is ProjectEntity) {
          return _buildRoute(ProjectDetailsPage(project: settings.arguments as ProjectEntity), settings);
        }
        return _buildRoute(
          const Scaffold(body: Center(child: Text('Error: Missing ProjectEntity argument'))),
          settings,
        );
      default:
        return _buildRoute(
          Scaffold(
            body: Center(child: Text('No route defined for ${settings.name}')),
          ),
          settings,
        );
    }
  }

  static PageRouteBuilder _buildRoute(Widget page, RouteSettings settings) {
    return PageRouteBuilder(
      settings: settings,
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        const begin = Offset(1.0, 0.0);
        const end = Offset.zero;
        const curve = Curves.easeInOutCubic;

        var tween = Tween(
          begin: begin,
          end: end,
        ).chain(CurveTween(curve: curve));

        return SlideTransition(position: animation.drive(tween), child: child);
      },
      transitionDuration: const Duration(milliseconds: 300),
    );
  }

  static void navigateTo(BuildContext context, String routeName, {Object? arguments}) {
    Navigator.pushNamed(context, routeName, arguments: arguments);
  }

  static void navigateAndReplace(BuildContext context, String routeName, {Object? arguments}) {
    Navigator.pushReplacementNamed(context, routeName, arguments: arguments);
  }

  static void navigateAndRemoveUntil(BuildContext context, String routeName, {Object? arguments}) {
    Navigator.pushNamedAndRemoveUntil(context, routeName, (route) => false, arguments: arguments);
  }

  static void goBack(BuildContext context) {
    Navigator.pop(context);
  }
}
