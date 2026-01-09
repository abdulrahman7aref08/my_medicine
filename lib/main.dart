
/*
import 'package:dawaii_app/scr/features/auth/presentation/screens/cart_screen.dart';
import 'package:dawaii_app/scr/features/auth/presentation/screens/categories_screen.dart';
import 'package:dawaii_app/scr/features/auth/presentation/screens/login_screen.dart';
import 'package:dawaii_app/scr/features/auth/presentation/screens/order_screen.dart';
import 'package:dawaii_app/scr/features/auth/presentation/screens/profile_screen.dart';
import 'package:flutter/material.dart';

// استيراد الملفات التي أنشأناها


// -------------------------------------------------------------------
// 1. ملف الثيم (App Theme)
// -------------------------------------------------------------------
class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      primaryColor: const Color(0xFFE31E24),
      scaffoldBackgroundColor: Colors.white,
      appBarTheme: const AppBarTheme(
        backgroundColor: Color(0xFFE31E24),
        elevation: 0,
        centerTitle: true,
        titleTextStyle: TextStyle(fontFamily: 'Cairo', fontSize: 18, fontWeight: FontWeight.bold),
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        selectedItemColor: Color(0xFFE31E24),
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
      ),
    );
  }
}

void main() {
  runApp(const MyMedicineApp());
}

class MyMedicineApp extends StatelessWidget {
  const MyMedicineApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My Medicine',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      // البداية من شاشة تسجيل الدخول
      home: const LoginScreen(),
    );
  }
}

// -------------------------------------------------------------------
// 2. شاشة التغليف (Main Wrapper) - لإدارة التنقل السفلي
// -------------------------------------------------------------------
class MainWrapper extends StatefulWidget {
  const MainWrapper({super.key});

  @override
  State<MainWrapper> createState() => _MainWrapperState();
}

class _MainWrapperState extends State<MainWrapper> {
  int _currentIndex = 2; // الرئيسية

  // ربط الواجهات العشر بمواقعها في الشريط السفلي
  final List<Widget> _pages = [
    const ProfileScreen(), // 0. حسابي
    const OrdersScreen(),  // 1. العروض/طلباتي
    const HomeScreen(),    // 2. الرئيسية
    const Center(child: Text("التذكير بالأدوية")), // 3. التذكير
    const CategoriesScreen(), // 4. الأقسام (المزيد)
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
          BottomNavigationBarItem(icon: Icon(Icons.local_offer_outlined), label: 'طلباتي'),
          BottomNavigationBarItem(
            icon: CircleAvatar(
              backgroundColor: Color(0xFFE31E24),
              child: Icon(Icons.home, color: Colors.white),
            ),
            label: 'الرئيسية',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.alarm), label: 'التذكير'),
          BottomNavigationBarItem(icon: Icon(Icons.grid_view), label: 'الأقسام'),
        ],
      ),
    );
  }
}

// -------------------------------------------------------------------
// 3. الواجهة الرئيسية (Home Screen)
// -------------------------------------------------------------------
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.shopping_basket_outlined, color: Colors.white),
          onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const CartScreen())),
        ),
        title: Container(
          height: 40,
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8)),
          child: const TextField(
            textAlign: TextAlign.right,
            decoration: InputDecoration(
              hintText: 'بحث عن دواء أو منتج',
              prefixIcon: Icon(Icons.search, color: Colors.grey),
              border: InputBorder.none,
              contentPadding: EdgeInsets.symmetric(vertical: 10),
            ),
          ),
        ),
        actions: [
          IconButton(icon: const Icon(Icons.qr_code_scanner, color: Colors.white), onPressed: () {}),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 15),
            // الأقسام العلوية مع خاصية الانتقال
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildCategoryItem(context, Icons.face, "المكياج"),
                _buildCategoryItem(context, Icons.clean_hands, "العناية"),
                _buildCategoryItem(context, Icons.child_friendly, "الأم والطفل"),
                _buildCategoryItem(context, Icons.health_and_safety, "الأقسام"),
              ],
            ),
            const SizedBox(height: 20),
            // البنر الإعلاني
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 15),
              height: 160,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                image: const DecorationImage(
                  image: NetworkImage('https://via.placeholder.com/400x160'),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            // زر الانتقال لكل المنتجات
            Padding(
              padding: const EdgeInsets.all(15.0),
              child: InkWell(
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const CategoriesScreen())),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Icon(Icons.arrow_back_ios, size: 18, color: Colors.red),
                    Text("تصفح جميع التصنيفات الطبية", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryItem(BuildContext context, IconData icon, String label) {
    return InkWell(
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const CategoriesScreen())),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(border: Border.all(color: Colors.grey.shade300), borderRadius: BorderRadius.circular(12)),
            child: Icon(icon, color: Colors.red, size: 30),
          ),
          const SizedBox(height: 8),
          Text(label, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }
}

 */

/*
import 'package:dawaii_app/scr/features/auth/presentation/providers/cart_provider.dart';
import 'package:dawaii_app/scr/features/auth/presentation/screens/splash_screen.dart';
import 'package:dawaii_app/scr/shared/theme/app_theme.dart';

// استيراد الملفات الخاصة بالمشروع
//import 'package:dawaii_app/scr/features/auth/presentation/screens/cart_screen.dart';
//import 'package:dawaii_app/scr/features/auth/presentation/screens/categories_screen.dart';
import 'package:dawaii_app/scr/features/auth/presentation/screens/login_screen.dart';
import 'package:dawaii_app/scr/shared/widgets/main_warpper.dart';
//import 'package:dawaii_app/scr/features/auth/presentation/screens/order_screen.dart';
//import 'package:dawaii_app/scr/features/auth/presentation/screens/profile_screen.dart';
//import 'package:dawaii_app/scr/features/auth/presentation/providers/api_provider.dart';
//import 'package:dawaii_app/scr/features/auth/data/models/product.dart';


import 'package:flutter/material.dart';
import 'package:provider/provider.dart'; // 1. استيراد مكتبة Provider
import 'package:shared_preferences/shared_preferences.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final prefs = await SharedPreferences.getInstance();
  final String? userEmail = prefs.getString('email');
  bool isLoggedIn = userEmail != null;

  runApp(
    // 3. تغليف التطبيق بالكامل بـ MultiProvider لتمكين السلة وغيرها
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CartProvider()),
        // يمكنك إضافة Providers أخرى هنا مستقبلاً (مثل UserProvider)
      ],
      child: MyMedicineApp(isLoggedIn: isLoggedIn),
    ),
  );
}

class MyMedicineApp extends StatelessWidget {
  final bool isLoggedIn;
  const MyMedicineApp({super.key, required this.isLoggedIn});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      // يبدأ التطبيق بشاشة الترحيب التي أنشأناها
      home: const SplashScreen(),
    );
  }
}
*/

import 'package:dawaii_app/scr/features/auth/presentation/providers/cart_provider.dart';
import 'package:dawaii_app/scr/features/auth/presentation/screens/splash_screen.dart';
import 'package:dawaii_app/scr/shared/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() async {
  // التأكد من تهيئة أدوات فلاتر قبل أي عملية أخرى
  WidgetsFlutterBinding.ensureInitialized();

  // يمكنك ترك فحص SharedPreferences هنا إذا كنت تريد استخدامه في أماكن أخرى،
  // ولكن الـ SplashScreen هي التي ستتولى توجيه المستخدم فعلياً.
  final prefs = await SharedPreferences.getInstance();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CartProvider()),
        // أضف أي Providers أخرى هنا
      ],
      child: const MyMedicineApp(),
    ),
  );
}

class MyMedicineApp extends StatelessWidget {
  const MyMedicineApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'My Medicine',
      theme: AppTheme.lightTheme, // تأكد من وجود ملف الثيم الخاص بك

      // نجعل البداية دائماً من الـ SplashScreen
      // وهي بدورها ستقرر هل تذهب لـ Login أو Register أو MainWrapper
      home: const SplashScreen(),
    );
  }
}

