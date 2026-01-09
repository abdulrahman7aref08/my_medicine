
/*
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../shared/widgets/main_warpper.dart';
import 'login_screen.dart';


class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    super.initState();
    _startNavigationTimer();
  }

  // دالة التحكم في وقت العرض وفحص حالة الدخول
  _startNavigationTimer() async {
    // 1. الانتظار لمدة 3 ثوانٍ لعرض الشعار (يمكنك تقليلها لـ 2 ثانية)
    await Future.delayed(const Duration(seconds: 3));

    // 2. فحص هل يوجد بيانات مستخدم مخزنة (تذكرني)
    final prefs = await SharedPreferences.getInstance();
    final bool isLoggedIn = prefs.getString('email') != null;

    if (!mounted) return;

    // 3. التوجيه الذكي
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => isLoggedIn ? const MainWrapper() : const LoginScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Container(
        width: double.infinity,
        height: double.infinity,
        // إضافة تدرج لوني خفيف للخلفية (اختياري لجعلها أكثر احترافية)
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.white, const Color(0xFFE31E24).withOpacity(0.05)],
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // الشعار في المنتصف مع حركة بسيطة (اختياري)
            Hero(
              tag: 'logo',
              child: Image.asset(
                'assets/images/logo.png',
                width: 180,
                height: 180,
              ),
            ),
            const SizedBox(height: 40),
            // مؤشر تحميل متناسق مع ألوان الهوية
            const CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(Color(0xFFE31E24)),
              strokeWidth: 3,
            ),
            const SizedBox(height: 20),
            // نص ترحيبي بسيط في الأسفل
            Text(
              "مرحباً بك في تطبيقك الصحي",
              style: TextStyle(
                color: Colors.grey.shade600,
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

 */

import 'dart:async';
import 'package:dawaii_app/scr/features/auth/presentation/screens/registration_screen.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../shared/widgets/main_warpper.dart';
import 'login_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    super.initState();
    _startNavigationTimer();
  }

  _startNavigationTimer() async {
    // 1. الانتظار لمدة 3 ثوانٍ لعرض الشعار
    await Future.delayed(const Duration(seconds: 3));

    // 2. الوصول للذاكرة المحلية
    final prefs = await SharedPreferences.getInstance();

    // فحص هل المستخدم مسجل دخوله حالياً (لديه جلسة نشطة)؟
    // نتحقق من وجود "email" أو أي مفتاح آخر يدل على أن الدخول ما زال فعالاً
    final bool isLoggedIn = prefs.getString('email') != null;

    if (!mounted) return;

    // 3. منطق التوجيه الثنائي (بناءً على طلبك الأخير)
    // - إذا كان isLoggedIn صحيحاً (جلسة نشطة) -> اذهب للرئيسية مباشرة.
    // - إذا كان جديداً أو سجل خروج -> اذهب دائماً لصفحة تسجيل الدخول (Login).

    Widget nextScreen = isLoggedIn ? const MainWrapper() : const LoginScreen();

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => nextScreen),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.white, const Color(0xFFE31E24).withOpacity(0.05)],
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // الشعار
            Hero(
              tag: 'logo',
              child: Image.asset(
                'assets/images/logo.png',
                width: 180,
                height: 180,
                errorBuilder: (context, error, stackTrace) =>
                const Icon(Icons.medical_services, size: 100, color: Color(0xFFE31E24)),
              ),
            ),
            const SizedBox(height: 40),
            // مؤشر التحميل
            const CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(Color(0xFFE31E24)),
              strokeWidth: 3,
            ),
            const SizedBox(height: 20),
            Text(
              "مرحباً بك في تطبيقك الصحي",
              style: TextStyle(
                color: Colors.grey.shade600,
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}