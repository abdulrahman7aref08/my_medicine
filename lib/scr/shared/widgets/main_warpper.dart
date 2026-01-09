/*
import 'package:flutter/material.dart';
import 'package:dawaii_app/scr/features/auth/presentation/screens/home_screen.dart'; // سننشئه بالأسفل

class MainWrapper extends StatefulWidget {
  const MainWrapper({super.key});

  @override
  State<MainWrapper> createState() => _MainWrapperState();
}

class _MainWrapperState extends State<MainWrapper> {
  int _currentIndex = 2; // لنبدأ بالرئيسية (الوسط)

  final List<Widget> _pages = [
    const Center(child: Text("حسابي")),
    const Center(child: Text("العروض")),
    const HomeScreen(), // الواجهة الرئيسية
    const Center(child: Text("التذكير")),
    const Center(child: Text("المزيد")),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'حسابي'),
          BottomNavigationBarItem(icon: Icon(Icons.local_offer_outlined), label: 'العروض'),
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'الرئيسية'),
          BottomNavigationBarItem(icon: Icon(Icons.alarm), label: 'التذكير'),
          BottomNavigationBarItem(icon: Icon(Icons.menu), label: 'المزيد'),
        ],
      ),
    );
  }
}

 */

import 'package:flutter/material.dart';
import '../../features/auth/presentation/screens/home_screen.dart';
import '../../features/auth/presentation/screens/order_screen.dart';
import '../../features/auth/presentation/screens/profile_screen.dart';
import 'app_drawer.dart';

class MainWrapper extends StatefulWidget {
  const MainWrapper({super.key});
  @override
  State<MainWrapper> createState() => _MainWrapperState();
}

class _MainWrapperState extends State<MainWrapper> {
  int _currentIndex = 2; // الرئيسية هي الافتراضية

  // قائمة الصفحات (تم إزالة القائمة الجانبية من هنا لأنها Drawer وليست صفحة مستقلة)
  final List<Widget> _pages = [
    const Center(child: Text("صفحة فارغة")),      // مكان المحجوز للقسم 0
    const Center(child: Text("صفحة التذكير")),    // تذكيراتي (1)
    const HomeScreen(),                          // الرئيسية (2)
    const OrdersScreen(),                        // طلباتي (3)
    const ProfileScreen(),                       // حسابي (4)
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // --- الحل لمشكلة الكيبورد ---
      resizeToAvoidBottomInset: false,

      drawer: const AppDrawer(),
      body: _pages[_currentIndex],

      // زر الرئيسية (Floating Action Button)
      floatingActionButton: FloatingActionButton(
        elevation: 4,
        backgroundColor: const Color(0xFFE31E24),
        onPressed: () => setState(() => _currentIndex = 2),
        child: const Icon(Icons.home, color: Colors.white, size: 30),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,

      // شريط التنقل السفلي
      bottomNavigationBar: BottomAppBar(
        shape: const CircularNotchedRectangle(),
        notchMargin: 8.0,
        child: SizedBox(
          height: 65,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // الجهة اليمنى: حسابي وطلباتي
              Row(
                children: [
                  _buildBottomItem(4, Icons.person_outline, "حسابي"),
                  _buildBottomItem(3, Icons.local_offer_outlined, "طلباتي"),
                ],
              ),
              // الجهة اليسرى: تذكيراتي والقائمة
              Row(
                children: [
                  _buildBottomItem(1, Icons.alarm, "تذكيراتي"),
                  // استخدام Builder هنا ضروري جداً لفتح الـ Drawer
                  Builder(
                    builder: (context) {
                      return _buildBottomItem(0, Icons.menu, "القائمة", isDrawer: true, drawerContext: context);
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // أداة بناء عناصر الشريط السفلي المطورة
  Widget _buildBottomItem(int index, IconData icon, String label, {bool isDrawer = false, BuildContext? drawerContext}) {
    // إذا كان العنصر هو Drawer، فلا نلونه بالأحمر إلا إذا كان هو المفتوح (اختياري)
    bool isSelected = _currentIndex == index && !isDrawer;

    return MaterialButton(
      minWidth: 60,
      onPressed: () {
        if (isDrawer && drawerContext != null) {
          Scaffold.of(drawerContext).openDrawer(); // فتح القائمة الجانبية
        } else {
          setState(() => _currentIndex = index);
        }
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: isSelected ? const Color(0xFFE31E24) : Colors.grey[600]),
          const SizedBox(height: 2),
          Text(
            label,
            style: TextStyle(
              fontSize: 10,
              color: isSelected ? const Color(0xFFE31E24) : Colors.grey[600],
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }
}
