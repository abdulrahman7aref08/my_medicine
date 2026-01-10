
import 'dart:async';
import 'package:dawaii_app/scr/features/presentation/screens/re_auth_screen.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../shared/widgets/main_warpper.dart';
import 'login_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {

  late AnimationController _controller;
  late Animation<double> _logoScale;
  late Animation<double> _fade;
  late Animation<Offset> _textSlide;

  bool _isLoggedIn = false;
  String _welcomeText = "مرحباً بك في تطبيقك الصحي";

  @override
  void initState() {
    super.initState();

    // 1. تهيئة الـ Controller
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );

    // 2. تهيئة جميع الحركات (Animations) التي كانت تسبب الخطأ
    _fade = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeIn,
    );

    _logoScale = Tween<double>(begin: 0.5, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutBack),
    );

    _textSlide = Tween<Offset>(
      begin: const Offset(0, 0.5),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );

    // 3. بدء تشغيل الأنيميشن
    _controller.forward();

    // 4. تشغيل منطق التحقق من تسجيل الدخول
    _initSplash();
  }

  Future<void> _initSplash() async {
    final prefs = await SharedPreferences.getInstance();
    _isLoggedIn = prefs.getString('email') != null;

    if (mounted) {
      setState(() {
        _welcomeText =
        _isLoggedIn ? "مرحباً بعودتك 👋" : "مرحباً بك في تطبيقك الصحي";
      });
    }

    // انتظار 3 ثوانٍ لعرض الشاشة
    await Future.delayed(const Duration(seconds: 3));

    if (!mounted) return;

    final int? lastExit = prefs.getInt('last_exit_time');
    bool needReLogin = false;

    if (lastExit != null) {
      if (DateTime.now()
          .difference(DateTime.fromMillisecondsSinceEpoch(lastExit))
          .inMinutes >=
          3) {
        needReLogin = true;
      }
    }

    Widget nextScreen;
    if (!_isLoggedIn) {
      nextScreen = const LoginScreen();
    } else if (needReLogin) {
      nextScreen = const ReAuthScreen();
    } else {
      nextScreen = const MainWrapper();
    }

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => nextScreen),
    );
  }

  @override
  void dispose() {
    _controller.dispose(); // تنظيف الذاكرة
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            /// الشعار مع الأنيميشن
            FadeTransition(
              opacity: _fade,
              child: ScaleTransition(
                scale: _logoScale,
                child: Image.asset(
                  'assets/images/logo.png',
                  width: 170,
                  height: 170,
                  errorBuilder: (_, __, ___) => Icon(
                    _isLoggedIn ? Icons.favorite : Icons.medical_services,
                    size: 120,
                    color: const Color(0xFFE31E24),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 30),

            /// النص المتغير مع الأنيميشن
            SlideTransition(
              position: _textSlide,
              child: FadeTransition(
                opacity: _fade,
                child: Text(
                  _welcomeText,
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey.shade600,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 30),

            const SizedBox(
              width: 24,
              height: 24,
              child: CircularProgressIndicator(
                strokeWidth: 2.5,
                valueColor: AlwaysStoppedAnimation(Color(0xFFE31E24)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
