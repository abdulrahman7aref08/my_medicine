// lib/src/config/routes/app_routes.dart

class AppRoutes {
  static const String splash = '/splash';
  static const String login = '/login';
  static const String register = '/register';
  static const String home = '/home';
  static const String medicationDetails = '/medicationDetails';
// ...
}



/*
import 'package:flutter/material.dart';
import '../modules/auth/presentation/pages/login_page.dart';
import '../modules/auth/presentation/pages/register_page.dart';
import '../modules/auth/presentation/pages/splash_page.dart';
// ملف ال navigation_routes
/// يحتوي على جميع أسماء الصفحات والمسارات
class AppRoutes {
  static const splash = "/";
  static const login = "/login";
  static const register = "/register";

  /// ربط الصفحات بالمسارات
  static Map<String, WidgetBuilder> routes = {
    splash: (context) => const SplashPage(),
    login: (context) => LoginPage(),
    register: (context) => RegisterPage(),
  };
}*/