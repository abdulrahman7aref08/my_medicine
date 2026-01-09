
/*
import 'package:dawaii_app/scr/features/auth/presentation/screens/registration_screen.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../shared/widgets/main_warpper.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _nameController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(25.0),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                const SizedBox(height: 60),
                const Icon(Icons.medical_services, size: 80, color: Color(0xFFE31E24)),
                const SizedBox(height: 20),
                const Text("تسجيل الدخول", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                const SizedBox(height: 30),

                // حقل الاسم
                _buildTextField(_nameController, "الاسم الكامل", Icons.person_outline, false),
                const SizedBox(height: 15),

                // حقل الإيميل
                _buildTextField(_emailController, "البريد الإلكتروني", Icons.email_outlined, false),
                const SizedBox(height: 15),

                // حقل كلمة المرور
                _buildTextField(null, "كلمة المرور", Icons.lock_outline, true),

                // 1. خاصية نسيت كلمة المرور
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () {
                      _showForgotPasswordDialog();
                    },
                    child: const Text("نسيت كلمة المرور؟", style: TextStyle(color: Colors.grey)),
                  ),
                ),

                const SizedBox(height: 20),

                // زر الدخول الرئيسي
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFE31E24),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                    onPressed: () async {
                      if (_formKey.currentState!.validate()) {
                        final prefs = await SharedPreferences.getInstance();
                        await prefs.setString('username', _nameController.text);
                        await prefs.setString('email', _emailController.text);
                        if (!mounted) return;
                        Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const MainWrapper()));
                      }
                    },
                    child: const Text("دخول", style: TextStyle(color: Colors.white, fontSize: 18)),
                  ),
                ),

                const SizedBox(height: 30),

                // 2. تسجيل الدخول الاجتماعي
                const Row(
                  children: [
                    Expanded(child: Divider()),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 10),
                      child: Text("أو سجل الدخول عبر"),
                    ),
                    Expanded(child: Divider()),
                  ],
                ),

                const SizedBox(height: 20),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _socialButton(Icons.g_mobiledata, Colors.red, "Google", () {
                      // منطق جوجل هنا
                    }),
                    const SizedBox(width: 20),
                    _socialButton(Icons.facebook, Colors.blue.shade800, "Facebook", () {
                      // منطق فيسبوك هنا
                    }),
                  ],
                ),

                // ... (بعد أزرار التواصل الاجتماعي)

                const SizedBox(height: 30),

// 3. رابط الانتقال لصفحة إنشاء حساب جديد
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    TextButton(
                      onPressed: () {
                        // الانتقال لصفحة التسجيل
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => const RegisterScreen()),
                        );
                      },
                      child: const Text(
                        "سجل الآن",
                        style: TextStyle(
                          color: Color(0xFFE31E24),
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ),
                    const Text("ليس لديك حساب؟"),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // أداة بناء الحقول لتقليل تكرار الكود
  Widget _buildTextField(TextEditingController? controller, String hint, IconData icon, bool isPass) {
    return TextFormField(
      controller: controller,
      obscureText: isPass,
      textAlign: TextAlign.right,
      decoration: InputDecoration(
        hintText: hint,
        prefixIcon: Icon(icon),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
      ),
      validator: (value) => value!.isEmpty ? "هذا الحقل مطلوب" : null,
    );
  }

  // أداة بناء أزرار التواصل الاجتماعي
  Widget _socialButton(IconData icon, Color color, String label, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.shade300),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          children: [
            Icon(icon, color: color, size: 30),
            const SizedBox(width: 5),
            Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }

  // نافذة "نسيت كلمة المرور"
  void _showForgotPasswordDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("استعادة كلمة المرور", textAlign: TextAlign.right),
        content: const Text("أدخل بريدك الإلكتروني لإرسال رابط استعادة كلمة المرور.", textAlign: TextAlign.right),
        actions: [
          TextField(decoration: const InputDecoration(hintText: "البريد الإلكتروني", border: OutlineInputBorder())),
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("إرسال")),
        ],
      ),
    );
  }
}

 */


import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../shared/widgets/main_warpper.dart';
import 'registration_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _emailOrPhoneController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _isPasswordVisible = false;

  @override
  void initState() {
    super.initState();
    _loadSavedInfo(); // جلب البيانات إذا كان قد سجل من قبل
  }

  // دالة جلب البيانات للمستخدم القديم (السيناريو رقم 2 في طلبك)
  _loadSavedInfo() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _emailOrPhoneController.text = prefs.getString('email') ?? prefs.getString('phone') ?? "";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(25.0),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                const SizedBox(height: 50),
                const Icon(Icons.medical_services, size: 80, color: Color(0xFFE31E24)),
                const SizedBox(height: 20),
                const Text("تسجيل الدخول", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                const SizedBox(height: 40),

                // حقل الإيميل أو الهاتف
                TextFormField(
                  controller: _emailOrPhoneController,
                  textAlign: TextAlign.right,
                  decoration: InputDecoration(
                    hintText: "البريد الإلكتروني أو رقم الهاتف",
                    prefixIcon: const Icon(Icons.person_outline, color: Color(0xFFE31E24)),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                    filled: true,
                    fillColor: Colors.grey.shade50,
                  ),
                  validator: (value) => value!.isEmpty ? "هذا الحقل مطلوب" : null,
                ),

                const SizedBox(height: 20),

                // حقل كلمة المرور مع زر الإظهار (العين)
                TextFormField(
                  controller: _passwordController,
                  obscureText: !_isPasswordVisible,
                  textAlign: TextAlign.right,
                  decoration: InputDecoration(
                    hintText: "كلمة المرور",
                    prefixIcon: const Icon(Icons.lock_outline, color: Color(0xFFE31E24)),
                    suffixIcon: IconButton(
                      icon: Icon(_isPasswordVisible ? Icons.visibility : Icons.visibility_off),
                      onPressed: () => setState(() => _isPasswordVisible = !_isPasswordVisible),
                    ),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                    filled: true,
                    fillColor: Colors.grey.shade50,
                  ),
                  validator: (value) => value!.isEmpty ? "كلمة المرور مطلوبة" : null,
                ),

                const SizedBox(height: 30),

                // زر الدخول
                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFE31E24)),
                    onPressed: () async {
                      if (_formKey.currentState!.validate()) {
                        final prefs = await SharedPreferences.getInstance();
                        // فحص هل البيانات المدخلة موجودة مسبقاً (محاكاة قاعدة البيانات)
                        String? savedEmail = prefs.getString('email');

                        if (savedEmail == _emailOrPhoneController.text) {
                          // إذا كان مسجلاً سابقاً -> يدخل للتطبيق
                          await prefs.setString('isLoggedIn', 'true');
                          if (!mounted) return;
                          Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const MainWrapper()));
                        } else {
                          // إذا كان جديداً (السيناريو رقم 1 في طلبك) -> تظهر رسالة "ليس لديك حساب"
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text("ليس لديك حساب مسجل بهذا البريد")),
                          );
                        }
                      }
                    },
                    child: const Text("دخول", style: TextStyle(color: Colors.white, fontSize: 18)),
                  ),
                ),

                const SizedBox(height: 25),

                // زر إنشاء حساب (الذي يضغط عليه المستخدم الجديد بعد فشل الدخول)
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    TextButton(
                      onPressed: () {
                        Navigator.push(context, MaterialPageRoute(builder: (_) => const RegisterScreen()));
                      },
                      child: const Text("إنشاء حساب جديد", style: TextStyle(color: Color(0xFFE31E24), fontWeight: FontWeight.bold)),
                    ),
                    const Text("ليس لديك حساب؟"),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}