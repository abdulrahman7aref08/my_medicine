/*
import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("الملف الشخصي")),
      body: Column(
        children: [
          const SizedBox(height: 30),
          // صورة المستخدم ومعلوماته الأساسية
          const CircleAvatar(
            radius: 50,
            backgroundColor: Color(0xFFE31E24),
            child: Icon(Icons.person, size: 60, color: Colors.white),
          ),
          const SizedBox(height: 10),
          const Text("اسم المستخدم", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const Text("user@example.com", style: TextStyle(color: Colors.grey)),
          const SizedBox(height: 30),

          // خيارات القائمة
          _buildProfileItem(Icons.shopping_bag_outlined, "طلباتي", () {}),
          _buildProfileItem(Icons.location_on_outlined, "عناوين التوصيل", () {}),
          _buildProfileItem(Icons.payment_outlined, "البطاقات البنكية", () {}),
          _buildProfileItem(Icons.settings_outlined, "الإعدادات", () {}),
          const Divider(),
          _buildProfileItem(Icons.logout, "تسجيل الخروج", () {
            // كود العودة لشاشة تسجيل الدخول
            Navigator.of(context).popUntil((route) => route.isFirst);
          }, color: Colors.red),
        ],
      ),
    );
  }

  Widget _buildProfileItem(IconData icon, String title, VoidCallback onTap, {Color color = Colors.black}) {
    return ListTile(
      onTap: onTap,
      leading: Icon(Icons.arrow_back_ios, size: 16, color: Colors.grey),
      title: Text(title, style: TextStyle(color: color), textAlign: TextAlign.right),
      trailing: Icon(icon, color: color),
    );
  }
}

 */

import 'package:dawaii_app/scr/features/auth/presentation/screens/payment_methods_screen.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'address_screen.dart';
import 'change_password_screen.dart';
import 'login_screen.dart';
import 'edit_profile_screen.dart';
import 'order_screen.dart'; // سننشئها بالأسفل

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String name = "جاري التحميل...";
  String email = "...";

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  // جلب البيانات لعرضها في البروفايل
  _loadData() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      name = prefs.getString('username') ?? "مستخدم غير معروف";
      email = prefs.getString('email') ?? "user@example.com";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("حسابي"),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.edit_outlined),
            onPressed: () async {
              // الانتقال لصفحة التعديل وانتظار العودة لتحديث البيانات
              await Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const EditProfileScreen()),
              );
              _loadData(); // إعادة تحميل البيانات بعد العودة
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // القسم العلوي
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 30),
              decoration: BoxDecoration(
                color: const Color(0xFFE31E24).withOpacity(0.05),
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                ),
              ),
              child: Column(
                children: [
                  const CircleAvatar(
                    radius: 50,
                    backgroundColor: Color(0xFFE31E24),
                    child: Icon(Icons.person, size: 60, color: Colors.white),
                  ),
                  const SizedBox(height: 15),
                  Text(name, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                  Text(email, style: const TextStyle(color: Colors.grey, fontSize: 14)),
                ],
              ),
            ),

            const SizedBox(height: 20),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  // تم ربط العناصر بصفحات (يمكنك إنشاء الصفحات لاحقاً)
                  _buildProfileItem(context, Icons.payment_outlined, "طرق الدفع", const PaymentMethodsScreen()),
                  _buildProfileItem(context, Icons.notifications_outlined, "الإشعارات", null),
                  _buildProfileItem(context, Icons.shopping_bag_outlined, "طلباتي السابقة", const OrdersScreen()),
                  _buildProfileItem(context, Icons.location_on_outlined, "عنوان التوصيل", const AddressScreen()),
                  _buildProfileItem(context, Icons.lock_outline, "تغيير كلمة المرور", const ChangePasswordScreen()),

                  const Divider(height: 40),

                  ListTile(
                    onTap: () async {
                      final prefs = await SharedPreferences.getInstance();
                      await prefs.clear(); // مسح البيانات عند الخروج
                      if (!mounted) return;
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(builder: (context) => const LoginScreen()),
                            (route) => false,
                      );
                    },
                    leading: const Icon(Icons.logout, color: Colors.red),
                    title: const Text("تسجيل الخروج", style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
                    trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.red),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileItem(BuildContext context, IconData icon, String title, Widget? targetScreen) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade100),
      ),
      child: ListTile(
        leading: Icon(icon, color: const Color(0xFFE31E24)),
        title: Text(title, style: const TextStyle(fontSize: 16)),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
        onTap: () {
          if (targetScreen != null) {
            Navigator.push(context, MaterialPageRoute(builder: (context) => targetScreen));
          } else {
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("صفحة $title قيد التطوير")));
          }
        },
      ),
    );
  }
}