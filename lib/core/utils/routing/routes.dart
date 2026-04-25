import 'package:flutter/material.dart';
import '../../../features/auth_view/presentation/view/auth_view.dart';
import '../../../features/splash/presentation/view/splash_view.dart';
import 'app_routes.dart';

class Routes {
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.splash:
        return MaterialPageRoute(builder: (_) => const SplashView());
      case AppRoutes.authView:
        return MaterialPageRoute(builder: (context) => const AuthView());
      default:
        return MaterialPageRoute(
          builder: (context) => Scaffold(
            body: Center(child: Text('No roure defined for ${settings.name}')),
          ),
        );
    }
  }
}
