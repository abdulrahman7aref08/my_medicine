/*
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../shared/widgets/main_warpper.dart'; // تأكد من صحة المسار لصفحتك الرئيسية

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  // 1. تعريف المتحكمات والمفتاح الخاص بالفورم
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  // 2. دالة حفظ البيانات والتحقق
  Future<void> _handleRegister() async {
    if (_formKey.currentState!.validate()) {
      final prefs = await SharedPreferences.getInstance();

      // حفظ البيانات في الذاكرة المحلية
      await prefs.setString('username', _nameController.text);
      await prefs.setString('email', _emailController.text);
      await prefs.setString('phone', _phoneController.text);
      // ملاحظة: في التطبيقات الحقيقية لا يفضل حفظ كلمة المرور نصياً هكذا لأسباب أمنية

      if (!mounted) return;

      // إظهار رسالة نجاح
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("تم إنشاء الحساب وحفظ البيانات بنجاح")),
      );

      // الانتقال للواجهة الرئيسية مباشرة وحذف سجل الصفحات السابقة
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (_) => const MainWrapper()),
            (route) => false,
      );
    }
  }

  @override
  void dispose() {
    // تنظيف الذاكرة
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("إنشاء حساب جديد"),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: Colors.black,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: _formKey, // ربط الفورم
          child: Column(
            children: [
              const Text(
                "أهلاً بك في My Medicine",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 30),

              _buildTextField("الاسم الكامل", _nameController, Icons.person_outline),
              const SizedBox(height: 15),

              _buildTextField("البريد الإلكتروني", _emailController, Icons.email_outlined, isEmail: true),
              const SizedBox(height: 15),

              _buildTextField("رقم الهاتف", _phoneController, Icons.phone_android_outlined),
              const SizedBox(height: 15),

              _buildTextField("كلمة المرور", _passwordController, Icons.lock_outline, isPassword: true),

              const SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFE31E24),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                  onPressed: _handleRegister, // استدعاء دالة الحفظ
                  child: const Text(
                    "إنشاء الحساب",
                    style: TextStyle(color: Colors.white, fontSize: 18),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // أداة بناء الحقول مع إضافة الـ Validator والمتحكم
  Widget _buildTextField(
      String hint,
      TextEditingController controller,
      IconData icon,
      {bool isPassword = false, bool isEmail = false}
      ) {
    return TextFormField(
      controller: controller,
      obscureText: isPassword,
      textAlign: TextAlign.right,
      decoration: InputDecoration(
        hintText: hint,
        prefixIcon: Icon(icon, color: const Color(0xFFE31E24)),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "هذا الحقل مطلوب";
        }
        if (isEmail && !value.contains('@')) {
          return "البريد الإلكتروني غير صحيح";
        }
        if (isPassword && value.length < 6) {
          return "كلمة المرور قصيرة جداً";
        }
        return null;
      },
    );
  }
}

 */

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../shared/widgets/main_warpper.dart';
import 'login_screen.dart'; // افترضنا وجود ملف تسجيل الدخول في نفس المجلد



import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../shared/widgets/main_warpper.dart';
import 'login_screen.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  // متغير للتحكم في رؤية كلمة المرور
  bool _isPasswordVisible = false;

  Future<void> _handleRegister() async {
    if (_formKey.currentState!.validate()) {
      final prefs = await SharedPreferences.getInstance();

      await prefs.setString('username', _nameController.text);
      await prefs.setString('email', _emailController.text);
      await prefs.setString('phone', _phoneController.text);

      // حفظ أن المستخدم مسجل الآن (لأغراض الفحص في الـ Splash)
      await prefs.setBool('isRegistered', true);

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("تم إنشاء الحساب بنجاح")),
      );

      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (_) => const MainWrapper()),
            (route) => false,
      );
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 25.0),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                const Icon(Icons.medical_services_outlined, size: 70, color: Color(0xFFE31E24)),
                const SizedBox(height: 10),
                const Text(
                  "إنشاء حساب جديد",
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 30),

                _buildTextField("الاسم الكامل", _nameController, Icons.person_outline),
                const SizedBox(height: 15),

                _buildTextField("البريد الإلكتروني", _emailController, Icons.email_outlined, isEmail: true),
                const SizedBox(height: 15),

                _buildTextField("رقم الهاتف", _phoneController, Icons.phone_android_outlined),
                const SizedBox(height: 15),

                // حقل كلمة المرور مع ميزة العين
                _buildTextField(
                  "كلمة المرور",
                  _passwordController,
                  Icons.lock_outline,
                  isPassword: true,
                  suffixIcon: IconButton(
                    icon: Icon(
                      _isPasswordVisible ? Icons.visibility : Icons.visibility_off,
                      color: Colors.grey,
                    ),
                    onPressed: () {
                      setState(() {
                        _isPasswordVisible = !_isPasswordVisible;
                      });
                    },
                  ),
                ),

                const SizedBox(height: 30),

                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFE31E24),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    onPressed: _handleRegister,
                    child: const Text("إنشاء الحساب", style: TextStyle(color: Colors.white, fontSize: 18)),
                  ),
                ),

                const SizedBox(height: 25),

                const Row(
                  children: [
                    Expanded(child: Divider()),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 10),
                      child: Text("أو التسجيل عبر", style: TextStyle(color: Colors.grey)),
                    ),
                    Expanded(child: Divider()),
                  ],
                ),

                const SizedBox(height: 20),

                // الأزرار الاجتماعية معدلة لتجنب SocketException
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _socialButton(Icons.g_mobiledata, Colors.red, () {
                      // منطق جوجل
                    }),
                    const SizedBox(width: 20),
                    _socialButton(Icons.facebook, Colors.blue.shade800, () {
                      // منطق فيسبوك
                    }),
                  ],
                ),

                const SizedBox(height: 20),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    TextButton(
                      onPressed: () {
                        Navigator.push(context, MaterialPageRoute(builder: (_) => const LoginScreen()));
                      },
                      child: const Text("سجل دخولك", style: TextStyle(color: Color(0xFFE31E24), fontWeight: FontWeight.bold)),
                    ),
                    const Text("لديك حساب بالفعل؟"),
                  ],
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(
      String hint,
      TextEditingController controller,
      IconData icon,
      {bool isPassword = false, bool isEmail = false, Widget? suffixIcon}
      ) {
    return TextFormField(
      controller: controller,
      obscureText: isPassword ? !_isPasswordVisible : false,
      textAlign: TextAlign.right,
      decoration: InputDecoration(
        hintText: hint,
        prefixIcon: Icon(icon, color: const Color(0xFFE31E24)),
        suffixIcon: suffixIcon,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        filled: true,
        fillColor: Colors.grey.shade50,
        contentPadding: const EdgeInsets.symmetric(vertical: 15, horizontal: 15),
      ),
      validator: (value) {
        if (value == null || value.isEmpty) return "هذا الحقل مطلوب";
        if (isEmail && !value.contains('@')) return "البريد غير صحيح";
        if (isPassword && value.length < 6) return "كلمة المرور ضعيفة (6 رموز على الأقل)";
        return null;
      },
    );
  }

  // تم تعديل الزر ليعمل بأيقونات النظام بدلاً من الروابط الخارجية
  Widget _socialButton(IconData icon, Color color, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 10),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.shade300),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(icon, color: color, size: 35),
      ),
    );
  }
}