import 'package:e_commerce_app/features/sign_up/presentation/view/sign_up_view.dart';
import 'package:flutter/material.dart';

import '../../../features/splash/presentation/view/splash_view.dart';
import 'app_routes.dart';

class Routes {
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.splash:
        return MaterialPageRoute(builder: (context) => const SplashView());
      case AppRoutes.signUp:
        return MaterialPageRoute(builder: (context) => const SignUpView());
      default:
        return MaterialPageRoute(
          builder: (context) => Scaffold(
            body: Center(child: Text('No roure defined for ${settings.name}')),
          ),
        );
    }
  }
}
