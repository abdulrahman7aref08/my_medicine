import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../features/presentation/screens/categories_screen.dart';
import '../../features/presentation/screens/login_screen.dart';
// استيراد الشاشات المطلوبة (تأكد من صحة المسارات لديك)
import '../../features/presentation/screens/order_screen.dart';
//import '../../features/presentation/screens/profile_screen.dart';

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
      name = prefs.getString('username') ?? "عبدالرحمن";
      email = prefs.getString('email') ?? "a@gmail.com";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column( // استخدمنا Column بدل ListView للتحكم بمكان زر الخروج في الأسفل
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

          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                _drawerItem(Icons.grid_view, 'الأقسام', () {
                  Navigator.pop(context);
                  Navigator.of(context).push(MaterialPageRoute(builder: (_) => const CategoriesScreen()));
                }),

                const Divider(),

                // الخيارات المضافة من شاشة "حسابي"
                _drawerItem(Icons.payment, 'طرق الدفع', () {
                  Navigator.pop(context);
                  // أضف المسار هنا
                }),

                _drawerItem(Icons.notifications_none, 'الإشعارات', () {
                  Navigator.pop(context);
                }),

                _drawerItem(Icons.shopping_bag_outlined, 'طلباتي السابقة', () {
                  Navigator.pop(context);
                  Navigator.of(context).push(MaterialPageRoute(builder: (_) => const OrdersScreen()));
                }),

                _drawerItem(Icons.location_on_outlined, 'عنوان التوصيل', () {
                  Navigator.pop(context);
                }),

                _drawerItem(Icons.lock_outline, 'تغيير كلمة المرور', () {
                  Navigator.pop(context);
                }),
              ],
            ),
          ),

          const Divider(),

          // زر تسجيل الخروج يبقى ثابتاً في أسفل القائمة
          ListTile(
            leading: const Icon(Icons.logout, color: Colors.grey),
            title: const Text('تسجيل الخروج', style: TextStyle(color: Colors.grey)),
            onTap: () async {
              final prefs = await SharedPreferences.getInstance();
              await prefs.clear(); // مسح كافة البيانات عند الخروج

              if (!context.mounted) return;

              Navigator.of(context, rootNavigator: true).pushAndRemoveUntil(
                MaterialPageRoute(builder: (_) => const LoginScreen()),
                    (route) => false,
              );
            },
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  // أداة مساعدة لبناء العناصر لضمان التناسق والتجاوب
  Widget _drawerItem(IconData icon, String title, VoidCallback onTap) {
    return ListTile(
      leading: Icon(icon, color: const Color(0xFFE31E24)),
      title: Text(title, style: const TextStyle(fontSize: 15)),
      trailing: const Icon(Icons.arrow_forward_ios, size: 14, color: Colors.grey),
      onTap: onTap,
    );
  }
}