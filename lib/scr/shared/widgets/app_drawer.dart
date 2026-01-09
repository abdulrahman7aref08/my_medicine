import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../features/auth/presentation/screens/categories_screen.dart';
import '../../features/auth/presentation/screens/login_screen.dart';

class AppDrawer extends StatefulWidget {
  const AppDrawer({super.key});

  @override
  State<AppDrawer> createState() => _AppDrawerState();
}

class _AppDrawerState extends State<AppDrawer> {
  String name = "جاري التحميل...";
  String email = "...";

  @override
  void initState() {
    super.initState();
    _loadUserData(); // استرجاع البيانات عند تشغيل القائمة
  }

  // دالة جلب البيانات من التخزين المحلي
  Future<void> _loadUserData() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      // تأكد أن المفاتيح 'username' و 'email' تطابق ما قمت بحفظه عند تسجيل الدخول
      name = prefs.getString('username') ?? "مستخدم غير معروف";
      email = prefs.getString('email') ?? "user@example.com";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          // رأس القائمة الجانبية (Header) مع البيانات المسترجعة
          UserAccountsDrawerHeader(
            decoration: const BoxDecoration(color: Color(0xFFE31E24)),
            accountName: Text(
              name,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            accountEmail: Text(email),
            currentAccountPicture: const CircleAvatar(
              backgroundColor: Colors.white,
              child: Icon(Icons.person, color: Color(0xFFE31E24), size: 40),
            ),
          ),

          // قسم الأقسام
          ListTile(
            leading: const Icon(Icons.grid_view, color: Color(0xFFE31E24)),
            title: const Text('الأقسام'),
            onTap: () {
              Navigator.pop(context); // إغلاق الـ Drawer أولاً
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const CategoriesScreen()),
              );
            },
          ),

          const Divider(), // فاصل جمالي

          // قسم تسجيل الخروج
          ListTile(
            leading: const Icon(Icons.logout, color: Colors.grey),
            title: const Text('تسجيل الخروج'),
            onTap: () async {
              final prefs = await SharedPreferences.getInstance();
              // حذف البيانات المخزنة
              await prefs.remove('username');
              await prefs.remove('email');
              // أو استخدام prefs.clear() لمسح كل شيء

              if (!context.mounted) return;

              // العودة لصفحة تسجيل الدخول وحذف كل الصفحات السابقة من الذاكرة
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => const LoginScreen()),
                    (route) => false,
              );
            },
          ),
        ],
      ),
    );
  }
}