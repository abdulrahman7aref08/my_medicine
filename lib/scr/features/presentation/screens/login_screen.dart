
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../shared/widgets/main_warpper.dart';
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
    _loadSavedInfo();
  }

  // جلب البيانات المخزنة مسبقاً لعرضها في حقل الإدخال تلقائياً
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

                // حقل كلمة المرور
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

                // زر الدخول المعدل
                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFE31E24)),
                    onPressed: () async {
                      if (_formKey.currentState!.validate()) {
                        final prefs = await SharedPreferences.getInstance();

                        // جلب البيانات المخزنة عند التسجيل للمقارنة
                        String? savedEmail = prefs.getString('email');
                        String? savedPassword = prefs.getString('password');

                        // التحقق من الإيميل
                        if (savedEmail == _emailOrPhoneController.text) {

                          // التحقق من كلمة المرور المدخلة مقابل المخزنة
                          if (savedPassword == _passwordController.text) {

                            // حفظ حالة الدخول وتحديث كلمة المرور في الذاكرة
                            await prefs.setString('email', _emailOrPhoneController.text);
                            await prefs.setString('password', _passwordController.text);
                            await prefs.setBool('isLoggedIn', true);

                            if (!mounted) return;
                            Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(builder: (_) => const MainWrapper())
                            );
                          } else {
                            // كلمة المرور غير متطابقة
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text("كلمة المرور غير صحيحة")),
                            );
                          }
                        } else {
                          // البريد غير موجود في الذاكرة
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