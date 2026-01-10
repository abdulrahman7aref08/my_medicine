
import 'package:dawaii_app/scr/features/presentation/providers/cart_provider.dart';
import 'package:dawaii_app/scr/features/presentation/screens/splash_screen.dart';
import 'package:dawaii_app/scr/shared/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() async {
  // التأكد من تهيئة أدوات فلاتر قبل أي عملية أخرى
  WidgetsFlutterBinding.ensureInitialized();

  // يمكنك ترك فحص SharedPreferences هنا إذا كنت تريد استخدامه في أماكن أخرى،
  // ولكن الـ SplashScreen هي التي ستتولى توجيه المستخدم فعلياً.
  final prefs = await SharedPreferences.getInstance();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CartProvider()),
        // أضف أي Providers أخرى هنا
      ],
      child: const MyMedicineApp(),
    ),
  );
}

class MyMedicineApp extends StatelessWidget {
  const MyMedicineApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'My Medicine',
      theme: AppTheme.lightTheme, // تأكد من وجود ملف الثيم الخاص بك

      // نجعل البداية دائماً من الـ SplashScreen
      // وهي بدورها ستقرر هل تذهب لـ Login أو Register أو MainWrapper
      home: const SplashScreen(),
    );
  }
}

