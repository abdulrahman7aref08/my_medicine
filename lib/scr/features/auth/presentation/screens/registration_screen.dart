// lib/src/features/auth/presentation/screens/registration_screen.dart

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:my_medicine/scr/features/auth/presentation/providers/auth_providers.dart';
// يجب تعديل هذا المسار بناءً على اسم حزمتك الحقيقي (my_medicine)
import 'package:my_medicine/scr/features/auth/presentation/viewmodels/auth_viewmodel.dart';
import 'package:my_medicine/scr/config/routes/app_routes.dart';
// قد تحتاج لاستيراد ملف الثيم إذا لم يكن متاحاً بشكل عام
 import 'package:my_medicine/scr/shared/theme/app_theme.dart';

class RegistrationScreen extends ConsumerWidget {
  const RegistrationScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);

    // 1. المتحكمات النصية (Controllers) والقراءة من الـ Providers
    final _nameController = ref.watch(_nameControllerProvider);
    final _emailController = ref.watch(_regEmailControllerProvider);
    final _passwordController = ref.watch(_regPasswordControllerProvider);
    final _confirmPasswordController = ref.watch(_confirmPasswordControllerProvider);
    final _phoneController = ref.watch(_phoneControllerProvider);

    final _selectedGender = ref.watch(_genderProvider);

    // ✅ 2. استخدام المزود الصحيح: authStateNotifierProvider
    final authState = ref.watch(authStateNotifierProvider);
    final authViewModel = ref.read(authStateNotifierProvider.notifier); // ✅ قراءة الـ Notifier

    final isLoading = authState is AuthLoading;

    // 2. استخدام ref.listen للتعامل مع الانتقال أو إظهار الأخطاء
    // ✅ 3. استخدام المزود الصحيح: authStateNotifierProvider
    ref.listen<AuthState>(authStateNotifierProvider, (previous, nextState) {
      if (!context.mounted) return;

      if (nextState is AuthSuccess) {
        Navigator.of(context).pushReplacementNamed(AppRoutes.home);
      } else if (nextState is AuthError) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(nextState.message, textAlign: TextAlign.right), backgroundColor: theme.colorScheme.error),
        );
      }
    });

    return Scaffold(
      appBar: AppBar(
        title: const Text('إنشاء حساب - 1'),
        actions: [
          IconButton(
            icon: const Icon(Icons.arrow_forward),
            onPressed: () => Navigator.pop(context),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 10),
            _buildInputField('الاسم الكامل', _nameController, TextInputType.name, 'أدخل اسمك بالكامل', theme),
            const SizedBox(height: 25),
            _buildInputField('الايميل', _emailController, TextInputType.emailAddress, 'example@mail.com', theme),
            const SizedBox(height: 25),
            _buildInputField('كلمة المرور', _passwordController, TextInputType.visiblePassword, '*********', theme, isObscure: true),
            const SizedBox(height: 25),
            _buildInputField('تأكيد كلمة المرور', _confirmPasswordController, TextInputType.visiblePassword, '*********', theme, isObscure: true),
            const SizedBox(height: 25),
            _buildPhoneInput(_phoneController, theme),
            const SizedBox(height: 25),
            _buildGenderSelection(context, ref, _selectedGender, theme),
            const SizedBox(height: 40),

            // 7. زر الدخول (تسجيل)
            ElevatedButton(
              onPressed: isLoading
                  ? null
                  : () async {
                FocusScope.of(context).unfocus();

                // ✅ تم تفعيل استدعاء دالة التسجيل (نفترض أنك ستضيفها في ViewModel لاحقاً)
                // يجب إضافة منطق التحقق من تطابق كلمات المرور هنا
                // يجب أيضاً إضافة دالة register إلى AuthViewModel
                //

                      await authViewModel.register(
                        email: _emailController.text,
                        password: _passwordController.text,
                        fullName: _nameController.text, // تم تغيير الاسم
                      );


                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('الواجهة جاهزة. يجب الآن ربط منطق التسجيل (Register Usecase).', textAlign: TextAlign.right)),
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
                  : const Text('تسجيل', style: TextStyle(fontSize: 16, color: Colors.white)),
            ),
            const SizedBox(height: 30),

            // 8. الدخول عبر الشبكات الاجتماعية (تم ترك الكود كما هو)
            const Text(
              'الدخول عبر',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14, color: Colors.grey),
            ),
            const SizedBox(height: 15),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildSocialButton('G', theme.colorScheme.error),
                const SizedBox(width: 20),
                _buildSocialButton('t', Colors.blue),
                const SizedBox(width: 20),
                _buildSocialButton('f', Colors.blue.shade800),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // ... (الوظائف المساعدة تبقى كما هي)

  // ----------------------------------------------------
  // 💡 الوظائف المساعدة لبناء الـ UI
  // ----------------------------------------------------

  Widget _buildInputField(
      String label,
      TextEditingController controller,
      TextInputType keyboardType,
      String hint,
      ThemeData theme,
      {bool isObscure = false}
      ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(label, style: theme.textTheme.titleMedium),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          keyboardType: keyboardType,
          obscureText: isObscure,
          textAlign: TextAlign.right,
          decoration: InputDecoration(
            hintText: hint,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
            contentPadding: const EdgeInsets.symmetric(vertical: 15.0, horizontal: 10.0),
          ),
        ),
      ],
    );
  }

  Widget _buildPhoneInput(TextEditingController controller, ThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text('رقم الجوال', style: theme.textTheme.titleMedium),
        const SizedBox(height: 8),
        Row(
          textDirection: TextDirection.rtl,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 10),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade400),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Text('+967', style: TextStyle(fontSize: 16)),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: TextField(
                controller: controller,
                keyboardType: TextInputType.phone,
                textAlign: TextAlign.right,
                decoration: InputDecoration(
                  hintText: 'XXXXXXXXX',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                  contentPadding: const EdgeInsets.symmetric(vertical: 15.0, horizontal: 10.0),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildGenderSelection(BuildContext context, WidgetRef ref, String selectedGender, ThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text('الجنس', style: theme.textTheme.titleMedium),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          textDirection: TextDirection.rtl,
          children: [
            _buildGenderOption('ذكر', 'male', selectedGender, ref, theme),
            const SizedBox(width: 20),
            _buildGenderOption('أنثى', 'female', selectedGender, ref, theme),
          ],
        ),
      ],
    );
  }

  Widget _buildGenderOption(String label, String value, String selectedGender, WidgetRef ref, ThemeData theme) {
    final isSelected = selectedGender == value;
    return GestureDetector(
      onTap: () => ref.read(_genderProvider.notifier).state = value,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? theme.primaryColor : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: isSelected ? theme.primaryColor : Colors.grey.shade400),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.white : theme.primaryColor,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  Widget _buildSocialButton(String iconText, Color color) {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(8),
      ),
      alignment: Alignment.center,
      child: Text(
        iconText,
        style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
      ),
    );
  }
}

// ----------------------------------------------------
// 💡 Providers الخاصة بـ Registration Screen (كما هي)
// ----------------------------------------------------

final _nameControllerProvider = Provider.autoDispose((ref) {
  final controller = TextEditingController();
  ref.onDispose(() => controller.dispose());
  return controller;
});

final _regEmailControllerProvider = Provider.autoDispose((ref) {
  final controller = TextEditingController();
  ref.onDispose(() => controller.dispose());
  return controller;
});

final _regPasswordControllerProvider = Provider.autoDispose((ref) {
  final controller = TextEditingController();
  ref.onDispose(() => controller.dispose());
  return controller;
});

final _confirmPasswordControllerProvider = Provider.autoDispose((ref) {
  final controller = TextEditingController();
  ref.onDispose(() => controller.dispose());
  return controller;
});

final _phoneControllerProvider = Provider.autoDispose((ref) {
  final controller = TextEditingController();
  ref.onDispose(() => controller.dispose());
  return controller;
});

final _genderProvider = StateProvider.autoDispose<String>((ref) => 'male');
