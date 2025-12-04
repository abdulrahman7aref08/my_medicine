// main.dart

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:my_medicine/scr/config/routes/app_routes.dart';
import 'package:my_medicine/scr/config/routes/app_router.dart';
import 'package:my_medicine/scr/shared/theme/app_theme.dart';
import 'package:my_medicine/scr/core/utils/injection_continer.dart' as di;
import 'package:my_medicine/scr/shared/theme/app_theme.dart'; // 💡 تم إضافة استيراد Theme

// تم حذف الاستيراد المكرر لـ app_theme.dart

// 🚀 دالة main هي نقطة البداية لتطبيقك
void main() async {

  // 1. 🎯 التأكد من تهيئة Flutter Widgets قبل أي عملية غير متزامنة (مثل SharedPreferences)
  WidgetsFlutterBinding.ensureInitialized();

  // 2. 🧩 تهيئة حقن التبعية (Dependency Injection) عبر GetIt
  await di.initCore();

  // 3. 🏞️ تشغيل التطبيق وتغليفه بـ ProviderScope لتمكين Riverpod
  runApp(const ProviderScope(child: MedicalApp()));
}

class MedicalApp extends StatelessWidget {
  // 💡 يجب التأكد من أن كلاس AppRoutes يحتوي على متغير ثابت اسمه 'splash'
  const MedicalApp({super.key});

  @override
  Widget build(BuildContext context) {
    // 💡 يجب التأكد من أن متغير 'appTheme' مُعرَّف كـ ThemeData في ملف app_theme.dart
    return MaterialApp(
      title: 'تطبيق الأدوية',
      debugShowCheckedModeBanner: false,
      theme: appTheme,

      // ✅ البدء من شاشة البداية للتحقق من حالة المصادقة
      initialRoute: AppRoutes.splash,

      // ✅ استخدام الراوتر لتوليد المسارات
      onGenerateRoute: AppRouter.onGenerateRoute,
    );
  }
}


