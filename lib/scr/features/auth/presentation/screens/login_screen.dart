// lib/src/features/auth/presentation/screens/login_screen.dart

// lib/src/features/auth/presentation/screens/login_screen.dart

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
// يجب تعديل هذا المسار بناءً على اسم حزمتك الحقيقي (my_medicine)
import 'package:my_medicine/scr/features/auth/presentation/viewmodels/auth_viewmodel.dart';
import 'package:my_medicine/scr/config/routes/app_routes.dart';
import 'package:my_medicine/scr/shared/theme/app_theme.dart'; // 💡 استيراد الثيم لاستخدام الألوان

// ✅ استيراد ملف Providers
import 'package:my_medicine/scr/features/auth/presentation/providers/auth_providers.dart';


class LoginScreen extends ConsumerWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    // 💡 الحصول على Controllers من Providers
    final _emailController = ref.watch(_emailControllerProvider);
    final _passwordController = ref.watch(_passwordControllerProvider);

    // 1. قراءة الحالة والـ ViewModel (نفترض وجود StateNotifierProvider)
    final authState = ref.watch(authStateNotifierProvider); // ✅ لمراقبة الحالة
    final authViewModel = ref.read(authStateNotifierProvider.notifier); // ✅ لاستدعاء الدوال
    final theme = Theme.of(context);

    // 2. استخدام ref.listen للتعامل مع الانتقال أو إظهار الأخطاء
    ref.listen<AuthState>(authStateNotifierProvider, (previous, nextState) { // ✅ الاستماع للحالة
      if (!context.mounted) return;

      if (nextState is AuthSuccess) {
        // رسالة ترحيب قبل الانتقال
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('تم تسجيل الدخول بنجاح!')),
        );
        Navigator.of(context).pushReplacementNamed(AppRoutes.home);
      } else if (nextState is AuthError) {
        // إظهار رسالة الخطأ
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(nextState.message, textAlign: TextAlign.right), backgroundColor: theme.colorScheme.error),
        );
      }
    });

    final isLoading = authState is AuthLoading;

    return Scaffold(
      appBar: AppBar(title: const Text('تسجيل الدخول')),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // ... (تصميم الأيقونة ورسالة الترحيب) ...
              Center(
                child: Container(
                  padding: const EdgeInsets.all(30),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: theme.colorScheme.primary.withOpacity(0.1),
                  ),
                  child: Icon(
                    Icons.person,
                    size: 80,
                    color: theme.colorScheme.primary,
                  ),
                ),
              ),
              const SizedBox(height: 25),
              const Text(
                'Please log in or sign up for an account',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 14, color: Colors.grey),
              ),
              const SizedBox(height: 40),

              // 🌟 حقل اسم المستخدم (البريد الإلكتروني) 🌟
              Text('اسم المستخدم', style: theme.textTheme.titleMedium),
              const SizedBox(height: 8),
              TextField(
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                textAlign: TextAlign.right,
                decoration: InputDecoration(
                  hintText: 'name@domaidawy.com',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                  contentPadding: const EdgeInsets.symmetric(vertical: 15.0, horizontal: 10.0),
                ),
              ),
              const SizedBox(height: 25),

              // 🌟 حقل كلمة المرور 🌟
              Text('كلمة المرور', style: theme.textTheme.titleMedium),
              const SizedBox(height: 8),
              TextField(
                controller: _passwordController,
                obscureText: true,
                textAlign: TextAlign.right,
                decoration: InputDecoration(
                  hintText: '*********',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                  contentPadding: const EdgeInsets.symmetric(vertical: 15.0, horizontal: 10.0),
                ),
              ),
              const SizedBox(height: 10),

              // 🌟 تذكرني ونسيت كلمة المرور 🌟
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Checkbox(value: false, onChanged: (val) {}),
                      const Text('ذكرني'),
                    ],
                  ),
                  TextButton(
                    onPressed: () {},
                    child: const Text('نسيت كلمة المرور', style: TextStyle(fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
              const SizedBox(height: 30),

              // 🌟 أزرار الدخول وإنشاء حساب 🌟
              Row(
                children: [
                  // 1. زر تسجيل الدخول
                  Expanded(
                    child: ElevatedButton(
                      onPressed: isLoading
                          ? null
                          : () async {
                        // إخفاء لوحة المفاتيح
                        FocusScope.of(context).unfocus();
                        // ✅ استدعاء الدالة الصحيحة في الـ ViewModel
                        await authViewModel.login(
                          _emailController.text,
                          _passwordController.text,
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: theme.primaryColor,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      ),
                      child: isLoading
                          ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                      )
                          : const Text('تسجيل دخول', style: TextStyle(fontSize: 16, color: Colors.white)),
                    ),
                  ),
                  const SizedBox(width: 15),

                  // 2. زر إنشاء حساب
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {},
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        side: BorderSide(color: theme.primaryColor),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      ),
                      child: Text('انشاء حساب', style: TextStyle(fontSize: 16, color: theme.primaryColor)),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // 🌟 زر الدخول كزائر 🌟
              TextButton(
                onPressed: () {},
                child: const Text(
                  'الدخول كزائر',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, decoration: TextDecoration.underline),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}

// 💡 تعريف الـ Providers للمتحكمات النصية (لا يحتاج لتعديل)
final _emailControllerProvider = Provider.autoDispose((ref) {
  final controller = TextEditingController(text: 'user@example.com');
  ref.onDispose(() => controller.dispose());
  return controller;
});

final _passwordControllerProvider = Provider.autoDispose((ref) {
  final controller = TextEditingController(text: 'password123');
  ref.onDispose(() => controller.dispose());
  return controller;
});



/*
class LoginScreen extends ConsumerWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // 💡 الحل: إنشاء المتحكمات كحالة محلية باستخدام ref.watch / ref.read
    final _emailController = ref.watch(_emailControllerProvider);
    final _passwordController = ref.watch(_passwordControllerProvider);

    // 1. قراءة الحالة والـ ViewModel
    final authState = ref.watch(authViewModelProvider);
    final authViewModel = ref.read(authViewModelProvider.notifier);
    final theme = Theme.of(context); // للوصول السهل إلى الثيم

    // 2. استخدام ref.listen للتعامل مع الانتقال أو إظهار الأخطاء
    ref.listen<AuthState>(authViewModelProvider, (previous, nextState) {
      if (!context.mounted) return;

      if (nextState is AuthSuccess) {
        Navigator.of(context).pushReplacementNamed(AppRoutes.home);
      } else if (nextState is AuthError) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(nextState.message, textAlign: TextAlign.right), backgroundColor: theme.colorScheme.error),
        );
      }
    });

    final isLoading = authState is AuthLoading;

    return Scaffold(
      appBar: AppBar(title: const Text('تسجيل الدخول')),
      body: SingleChildScrollView( // للسماح بالتمرير في الشاشات الصغيرة
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // 💡 تصميم الأيقونة الدائرية (مطابقة للصورة)
              Center(
                child: Container(
                  padding: const EdgeInsets.all(30),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: theme.colorScheme.primary.withOpacity(0.1), // لون خفيف للخلفية الدائرية
                  ),
                  child: Icon(
                    Icons.person,
                    size: 80,
                    color: theme.colorScheme.primary,
                  ),
                ),
              ),
              const SizedBox(height: 25),
              // رسالة الترحيب
              const Text(
                'Please log in or sign up for an account',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 14, color: Colors.grey),
              ),
              const SizedBox(height: 40),

              // 🌟 حقل اسم المستخدم (البريد الإلكتروني) 🌟
              Text('اسم المستخدم', style: theme.textTheme.titleMedium),
              const SizedBox(height: 8),
              TextField(
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                textAlign: TextAlign.right, // محاذاة النص لليمين
                decoration: InputDecoration(
                  hintText: 'name@domaidawy.com',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                  contentPadding: const EdgeInsets.symmetric(vertical: 15.0, horizontal: 10.0),
                ),
              ),
              const SizedBox(height: 25),

              // 🌟 حقل كلمة المرور 🌟
              Text('كلمة المرور', style: theme.textTheme.titleMedium),
              const SizedBox(height: 8),
              TextField(
                controller: _passwordController,
                obscureText: true,
                textAlign: TextAlign.right, // محاذاة النص لليمين
                decoration: InputDecoration(
                  hintText: '*********',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                  contentPadding: const EdgeInsets.symmetric(vertical: 15.0, horizontal: 10.0),
                ),
              ),
              const SizedBox(height: 10),

              // 🌟 تذكرني ونسيت كلمة المرور 🌟
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // تذكرني (checkbox)
                  Row(
                    children: [
                      Checkbox(value: false, onChanged: (val) {}), // مؤقتاً
                      const Text('ذكرني'),
                    ],
                  ),

                  // نسيت كلمة المرور (TextButton)
                  TextButton(
                    onPressed: () {},
                    child: const Text('نسيت كلمة المرور', style: TextStyle(fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
              const SizedBox(height: 30),

              // 🌟 أزرار الدخول وإنشاء حساب 🌟
              Row(
                children: [
                  // 1. زر تسجيل الدخول
                  Expanded(
                    child: ElevatedButton(
                      onPressed: isLoading
                          ? null
                          : () async {
                        FocusScope.of(context).unfocus();
                        await authViewModel.login(
                          _emailController.text,
                          _passwordController.text,
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: theme.primaryColor, // لون أساسي للتطبيق
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      ),
                      child: isLoading
                          ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                      )
                          : const Text('تسجيل دخول', style: TextStyle(fontSize: 16, color: Colors.white)),
                    ),
                  ),
                  const SizedBox(width: 15),

                  // 2. زر إنشاء حساب
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {
                        Navigator.of(context).pushNamed(AppRoutes.register);
                      }, // في المستقبل نوجه لشاشة التسجيل
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        side: BorderSide(color: theme.primaryColor),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      ),
                      child: Text('انشاء حساب', style: TextStyle(fontSize: 16, color: theme.primaryColor)),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // 🌟 زر الدخول كزائر 🌟
              TextButton(
                onPressed: () {},
                child: const Text(
                  'الدخول كزائر',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, decoration: TextDecoration.underline),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}

// 💡 تعريف الـ Providers للمتحكمات النصية (لا يحتاج لتعديل)
final _emailControllerProvider = Provider.autoDispose((ref) {
  final controller = TextEditingController(text: 'user@example.com');
  ref.onDispose(() => controller.dispose());
  return controller;
});

final _passwordControllerProvider = Provider.autoDispose((ref) {
  final controller = TextEditingController(text: 'password123');
  ref.onDispose(() => controller.dispose());
  return controller;
});

*/



