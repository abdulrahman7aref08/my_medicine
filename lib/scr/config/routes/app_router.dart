// 🚀 الوظيفة: مولد المسارات (Route Generator). يربط أسماء المسارات (AppRoutes) بالشاشات الفعلية (Widgets).

// lib/src/config/routes/app_router.dart

import 'package:flutter/material.dart';
// 💡 تأكد من أن هذا المسار والاستيراد صحيح:
import 'package:my_medicine/scr/config/routes/app_routes.dart';
// 💡 الحل: يجب التأكد من أن شاشتك اسمها LoginScreen، وليس LoginPage
import 'package:my_medicine/scr/features/auth/presentation/screens/login_screen.dart';
import 'package:my_medicine/scr/features/auth/presentation/screens/registration_screen.dart';

// ✅ يجب استيراد شاشة البداية الجديدة
import 'package:my_medicine/scr/features/auth/presentation/screens/splash_screen.dart';

// 💡 شاشة وهمية مؤقتة للشاشة الرئيسية
class DummyHomePage extends StatelessWidget {
  const DummyHomePage({super.key});
  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: Center(child: Text('الشاشة الرئيسية (Home Screen)')));
  }
}

class AppRouter {
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {

    // ✅ المسار الأولي - شاشة البداية (Splash)
      case AppRoutes.splash:
        return MaterialPageRoute(
          // 🎯 التوجيه الصحيح إلى SplashPage
          builder: (_) => const SplashPage(),
          settings: settings,
        );

    // مسار شاشة الدخول
      case AppRoutes.login:
        return MaterialPageRoute(
          builder: (_) => const LoginScreen(),
          settings: settings,
        );

    // مسار الصفحة الرئيسية
      case AppRoutes.home:
        return MaterialPageRoute(
          // 💡 التوجيه إلى الشاشة الرئيسية المؤقتة
          builder: (_) => const DummyHomePage(),
          settings: settings,
        );

    // التعامل مع المسارات غير المعروفة
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            appBar: AppBar(title: const Text('خطأ')),
            body: Center(
              child: Text('لا يمكن العثور على المسار: ${settings.name}'),
            ),
          ),
        );
    }
  }
}

/*
class AppRouter {
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {

    // المسار الأولي - شاشة الدخول
      case AppRoutes.login:
        return MaterialPageRoute(
          // 💡 الحل: استخدام الاسم الصحيح LoginScreen
          builder: (_) => const LoginScreen(),
          settings: settings,
        );

    // مسار الصفحة الرئيسية
      case AppRoutes.home:
        return MaterialPageRoute(
          builder: (_) => const Scaffold(body: Center(child: Text('Home Screen (Products)'))),
          settings: settings,
        );

    // المسارات الأخرى (مثل شاشة Splash)
      case AppRoutes.register:
        return MaterialPageRoute(
          // 💡 الحل: استخدام الاسم الصحيح LoginScreen (كما في خطتك المؤقتة)
          builder: (_) => const RegistrationScreen(),
          settings: settings,
        );

    // التعامل مع المسارات غير المعروفة
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            appBar: AppBar(title: const Text('خطأ')),
            body: Center(
              child: Text('لا يمكن العثور على المسار: ${settings.name}'),
            ),
          ),
        );
    }
  }
}

*/