// lib/src/features/auth/presentation/screens/splash_screen.dart

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:my_medicine/scr/config/routes/app_routes.dart';
import 'package:my_medicine/scr/features/auth/presentation/providers/auth_providers.dart';
import 'package:my_medicine/scr/features/auth/presentation/viewmodels/auth_viewmodel.dart';

class SplashPage extends ConsumerStatefulWidget {
  const SplashPage({super.key});

  @override
  ConsumerState<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends ConsumerState<SplashPage> {

  @override
  void initState() {
    super.initState();

    // 💡 نؤجل استدعاء دالة التحقق إلى ما بعد بناء الإطار الأول لضمان تهيئة الكونتكست
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // 🎯 استدعاء دالة التحقق من الحالة فوراً
      ref.read(authStateNotifierProvider.notifier).checkAuthenticationStatus();
    });
  }

  @override
  Widget build(BuildContext context) {
    // 1. مراقبة حالة المصادقة
    // نستخدم ref.watch هنا فقط لضمان بقاء الـ Provider نشطاً
    ref.watch(authStateNotifierProvider);

    // 2. استخدام ref.listen للتعامل مع الانتقال (Navigation)
    ref.listen<AuthState>(authStateNotifierProvider, (previous, nextState) {
      if (!context.mounted) return;

      // ✅ إذا كانت الحالة: تم تسجيل الدخول -> اذهب للصفحة الرئيسية
      if (nextState is AuthAuthenticated) {
        Navigator.of(context).pushReplacementNamed(AppRoutes.home);
      }
      // ✅ إذا كانت الحالة: غير مسجل -> اذهب لصفحة الدخول
      else if (nextState is AuthUnauthenticated) {
        Navigator.of(context).pushReplacementNamed(AppRoutes.login);
      }
    });

    // شاشة البداية (واجهة مستخدم بسيطة)
    return const Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // [attachment_0](attachment)
            Text(
              'تطبيق الأدوية',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 30),
            CircularProgressIndicator(),
            SizedBox(height: 10),
            Text('جاري التحقق من حالة المصادقة...', style: TextStyle(color: Colors.grey)),
          ],
        ),
      ),
    );
  }
}
