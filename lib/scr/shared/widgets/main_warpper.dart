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
  int _currentIndex = 2;

  // مفتاح التحكم في الملاحة الداخلية
  final GlobalKey<NavigatorState> _navigatorKey = GlobalKey<NavigatorState>();

  // دالة لتغيير الصفحات من داخل أي مكان في التطبيق
  void _onTap(int index) {
    setState(() {
      _currentIndex = index;
    });

    // عند الضغط على الأزرار الأساسية، نعود لجذر التنقل الداخلي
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

      // هنا السر: Navigator داخلي يجعل الشريط السفلي ثابتاً
      body: Navigator(
        key: _navigatorKey,
        onGenerateRoute: (RouteSettings settings) {
          Widget page;
          switch (settings.name) {
            case '/': page = const HomeScreen(); break;
            case '/reminders': page = const Center(child: Text("صفحة التذكيرات")); break;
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
          // الحساب والطلبات تفتح فوق البرواز (كما طلبت سابقاً)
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