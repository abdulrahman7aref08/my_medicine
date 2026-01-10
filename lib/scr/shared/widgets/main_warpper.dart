import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart'; // أضفنا هذا الاستيراد
import '../../features/presentation/screens/home_screen.dart';
import '../../features/presentation/screens/order_screen.dart';
import '../../features/presentation/screens/profile_screen.dart';
import 'app_drawer.dart';

class MainWrapper extends StatefulWidget {
  const MainWrapper({super.key});
  @override
  State<MainWrapper> createState() => _MainWrapperState();
}

// 1. أضفنا WidgetsBindingObserver لمراقبة حالة التطبيق
class _MainWrapperState extends State<MainWrapper> with WidgetsBindingObserver {
  int _currentIndex = 2;
  final GlobalKey<NavigatorState> _navigatorKey = GlobalKey<NavigatorState>();

  @override
  void initState() {
    super.initState();
    // 2. تسجيل المراقب عند تشغيل الشاشة
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    // 3. إزالة المراقب عند إغلاق الشاشة
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  // 4. هذه الدالة هي المحرك الأساسي: يتم استدعاؤها فور خروج المستخدم من التطبيق
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused || state == AppLifecycleState.inactive) {
      _saveExitTime();
    }
  }

  // دالة حفظ وقت الخروج بالملي ثانية
  Future<void> _saveExitTime() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('last_exit_time', DateTime.now().millisecondsSinceEpoch);
  }

  void _onTap(int index) {
    setState(() {
      _currentIndex = index;
    });

    switch (index) {
      case 1: _navigatorKey.currentState?.pushReplacementNamed('/reminders'); break;
      case 2: _navigatorKey.currentState?.pushReplacementNamed('/'); break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      drawer: const AppDrawer(),
      body: Navigator(
        key: _navigatorKey,
        onGenerateRoute: (RouteSettings settings) {
          Widget page;
          switch (settings.name) {
            case '/': page = const HomeScreen(); break;
            case '/reminders': page = const Center(child: Text(" التذكيرات قيد التطوير")); break;
            default: page = const HomeScreen();
          }
          return MaterialPageRoute(builder: (_) => page);
        },
      ),
      floatingActionButton: FloatingActionButton(
        elevation: 4,
        backgroundColor: const Color(0xFFE31E24),
        onPressed: () => _onTap(2),
        child: const Icon(Icons.home, color: Colors.white, size: 30),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: BottomAppBar(
        shape: const CircularNotchedRectangle(),
        notchMargin: 8.0,
        child: SizedBox(
          height: 65,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  _buildBottomItem(4, Icons.person_outline, "حسابي", isFullScreen: true),
                  _buildBottomItem(3, Icons.local_offer_outlined, "طلباتي", isFullScreen: true),
                ],
              ),
              Row(
                children: [
                  _buildBottomItem(1, Icons.alarm, "تذكيراتي"),
                  Builder(builder: (context) => _buildBottomItem(0, Icons.menu, "القائمة", isDrawer: true, drawerContext: context)),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBottomItem(int index, IconData icon, String label, {bool isDrawer = false, bool isFullScreen = false, BuildContext? drawerContext}) {
    bool isSelected = _currentIndex == index && !isDrawer && !isFullScreen;
    return MaterialButton(
      minWidth: 60,
      onPressed: () {
        if (isDrawer && drawerContext != null) {
          Scaffold.of(drawerContext).openDrawer();
        } else if (isFullScreen) {
          Widget target = (index == 4) ? const ProfileScreen() : const OrdersScreen();
          Navigator.of(context, rootNavigator: true).push(MaterialPageRoute(builder: (_) => target));
        } else {
          _onTap(index);
        }
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: isSelected ? const Color(0xFFE31E24) : Colors.grey[600]),
          Text(label, style: TextStyle(fontSize: 10, color: isSelected ? const Color(0xFFE31E24) : Colors.grey[600])),
        ],
      ),
    );
  }
}