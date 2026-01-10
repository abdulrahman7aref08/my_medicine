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
    _loadUserData();
  }

  Future<void> _loadUserData() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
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
          UserAccountsDrawerHeader(
            decoration: const BoxDecoration(color: Color(0xFFE31E24)),
            accountName: Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
            accountEmail: Text(email),
            currentAccountPicture: const CircleAvatar(
              backgroundColor: Colors.white,
              child: Icon(Icons.person, color: Color(0xFFE31E24), size: 40),
            ),
          ),

          // --- تعديل قسم الأقسام ليبقى داخل البرواز ---
          ListTile(
            leading: const Icon(Icons.grid_view, color: Color(0xFFE31E24)),
            title: const Text('الأقسام'),
            onTap: () {
              // 1. إغلاق القائمة الجانبية
              Navigator.pop(context);

              // 2. الفتح داخل الـ MainWrapper (الشريط السفلي سيبقى ظاهراً)
              // نستخدم Navigator.of(context) العادي لأنه سيستهدف الـ Navigator الداخلي
              Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const CategoriesScreen()),
              );
            },
          ),

          const Divider(),

          ListTile(
            leading: const Icon(Icons.logout, color: Colors.grey),
            title: const Text('تسجيل الخروج'),
            onTap: () async {
              final prefs = await SharedPreferences.getInstance();
              await prefs.remove('username');
              await prefs.remove('email');

              if (!context.mounted) return;

              // عند تسجيل الخروج، نستخدم rootNavigator: true لكسر البرواز والعودة للـ Login
              Navigator.of(context, rootNavigator: true).pushAndRemoveUntil(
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