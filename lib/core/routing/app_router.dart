import 'package:flutter/material.dart';
import 'package:m_gold/core/presentation/home_page.dart';
import 'package:m_gold/core/routing/routes.dart';

class AppRouter {
  Route generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.HomeScreen:
        return MaterialPageRoute(
          builder: (context) {
            return HomeScreen();
          },
        );

      default:
        return MaterialPageRoute(
          builder: (context) {
            return Scaffold(
              body: Center(
                child: Text('No route defined for ${settings.name}'),
              ), // Center
            ); // Scaffold
          },
        ); // MaterialPageRoute
    }
  }
}
