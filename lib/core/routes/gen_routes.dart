import 'package:flutter/material.dart';
import 'package:news_app/core/routes/app_routes.dart';
import 'package:news_app/features/home/presenter/screens/home_screen.dart';
import 'package:news_app/features/home/presenter/widgets/web_view_page.dart';
import 'package:news_app/features/splash/presenter/screens/splash_screen.dart';

Route<dynamic>? onGenerateRoute(RouteSettings settings) {
  switch (settings.name) {
    case AppRoutes.splashScreen:
      return MaterialPageRoute(
        builder: (context) => SplashScreen(),
        settings: settings,
      );
    case AppRoutes.homeScreen:
      return MaterialPageRoute(
        builder: (context) => HomeScreen(),
        settings: settings,
      );
    default:
      return MaterialPageRoute(
        builder: (context) => SplashScreen(),
        settings: settings,
      );
  }
}