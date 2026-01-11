import 'package:flutter/material.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _emailController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    // الحصول على أبعاد الشاشة
    final size = MediaQuery.of(context).size;
    final isSmallScreen = size.height < 600;

    return Scaffold(
      appBar: AppBar(
        title: const Text("استعادة كلمة المرور"),
        backgroundColor: const Color(0xFFE31E24),
        centerTitle: true,
        elevation: 0,
      ),
      body: SafeArea(
        // 1. استخدام SingleChildScrollView لمنع أخطاء التجاوز (Overflow) عند ظهور الكيبورد
        child: SingleChildScrollView(
          child: Padding(
            // 2. استخدام نسبة من عرض الشاشة للبادينج بدل القيم الثابتة
            padding: EdgeInsets.symmetric(horizontal: size.width * 0.08),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // 3. مسافات مرنة بناءً على ارتفاع الشاشة
                SizedBox(height: size.height * 0.05),

                // 4. حجم أيقونة متجاوب
                Icon(
                    Icons.lock_reset,
                    size: isSmallScreen ? 80 : 120,
                    color: const Color(0xFFE31E24)
                ),

                SizedBox(height: size.height * 0.03),

                const Text(
                  "أدخل بريدك الإلكتروني المسجل وسنرسل لك رابطاً لاستعادة كلمة المرور",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey,
                      height: 1.5 // لتحسين القراءة في الشاشات المختلفة
                  ),
                ),

                SizedBox(height: size.height * 0.05),

                TextFormField(
                  controller: _emailController,
                  textAlign: TextAlign.right,
                  keyboardType: TextInputType.emailAddress,
                  decoration: InputDecoration(
                    hintText: "البريد الإلكتروني",
                    prefixIcon: const Icon(Icons.email_outlined, color: Color(0xFFE31E24)),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    contentPadding: const EdgeInsets.symmetric(vertical: 18, horizontal: 15),
                  ),
                ),

                SizedBox(height: size.height * 0.04),

                // 5. زر بعرض متجاوب وارتفاع ثابت مريح للمس
                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFE31E24),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("تم إرسال رابط الاستعادة إلى بريدك")),
                      );
                      Navigator.pop(context);
                    },
                    child: const Text(
                        "إرسال",
                        style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)
                    ),
                  ),
                ),

                // مساحة إضافية في الأسفل لتجنب التصاق العناصر بحافة الشاشة
                SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}