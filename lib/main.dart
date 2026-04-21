import 'package:e_commerce_app/core/utils/routing/app_routes.dart';
import 'package:flutter/material.dart';

import 'core/utils/routing/routes.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      onGenerateRoute: Routes.onGenerateRoute,
      initialRoute: AppRoutes.signUp,
    );
  }
}
