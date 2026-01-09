

import '../../../../shared/widgets/category_section.dart';
//import '../../data/models/product.dart';
//import '../providers/api_provider.dart';


import 'package:flutter/material.dart';
import 'dart:async'; // ضروري للتمرير التلقائي
import 'cart_screen.dart';
import 'categories_screen.dart'; // للانتقال لصفحة الأقسام

// 1. استبدال الاستيراد الخاطئ بالملف الصحيح الموجود عندك
import 'medication_list_screen.dart';

class HomeScreen extends StatefulWidget {
const HomeScreen({super.key});

@override
State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
final PageController _pageController = PageController(initialPage: 0);
int _currentPage = 0;
Timer? _timer;

@override
void initState() {
super.initState();
_timer = Timer.periodic(const Duration(seconds: 3), (Timer timer) {
if (_currentPage < 2) {
_currentPage++;
} else {
_currentPage = 0;
}
if (_pageController.hasClients) {
_pageController.animateToPage(_currentPage, duration: const Duration(milliseconds: 350), curve: Curves.easeIn);
}
});
}

@override
void dispose() {
_timer?.cancel();
_pageController.dispose();
super.dispose();
}

@override
Widget build(BuildContext context) {
return Scaffold(
backgroundColor: const Color(0xFFF8F9FA),
appBar: PreferredSize(
preferredSize: const Size.fromHeight(100),
child: Container(
padding: const EdgeInsets.only(top: 45, left: 15, right: 15, bottom: 15),
color: const Color(0xFFE31E24),
child: Column(
mainAxisAlignment: MainAxisAlignment.end,
children: [
Row(
children: [
// أيقونة السلة تنقلك إلى CardScreen
GestureDetector(
onTap: () {
 Navigator.push(context, MaterialPageRoute(builder: (_) => const CartScreen()));
},
child: const Badge(
label: Text('2'),
child: Icon(Icons.shopping_basket_outlined, color: Colors.white, size: 28)
),
),
const SizedBox(width: 15),
Expanded(
child: Container(
height: 45,
decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(10)),
child: const TextField(
textAlign: TextAlign.right,
decoration: InputDecoration(
hintText: 'بحث',
prefixIcon: Icon(Icons.qr_code_scanner, color: Colors.grey),
suffixIcon: Icon(Icons.search, color: Colors.grey),
border: InputBorder.none,
),
),
),
),
const SizedBox(width: 15),
// شعار التطبيق (Logo) بدلاً من الأيقونة العادية
Image.asset(
'assets/images/logo.png', // تأكد من إضافة مسار شعارك هنا
height: 35,
width: 35,
//color: Colors.white, // اختياري إذا كان الشعار يحتاج لون موحد
errorBuilder: (context, error, stackTrace) =>
const Icon(Icons.adjust, color: Colors.white, size: 32),
),
],
),
const SizedBox(height: 10),
],
),
),
),
body: SingleChildScrollView(
child: Column(
children: [
const SizedBox(height: 20),
// الأقسام الأفقية المعلم عليها في الصورة
SingleChildScrollView(
scrollDirection: Axis.horizontal,
reverse: true, // لتبدأ من اليمين كما في الصورة
child: Row(
children: [
_buildTopCategory(context, "حياة صحية", Icons.health_and_safety_outlined, "health"),
_buildTopCategory(context, "الأم والطفل", Icons.child_friendly_outlined, "baby"),
_buildTopCategory(context, "العناية الشخصية", Icons.clean_hands_outlined, "care"),
_buildTopCategory(context, "المكياج والاكسسوارات", Icons.face_retouching_natural_outlined, "makeup"),
],
),
),
const SizedBox(height: 20),
// السلايدر
SizedBox(
height: 170,
child: PageView(
controller: _pageController,
onPageChanged: (index) => setState(() => _currentPage = index),

children: [
_buildSlideImage('assets/images/1.png'),
_buildSlideImage('assets/images/2.png'),
_buildSlideImage('assets/images/3.png'),
_buildSlideImage('assets/images/1.png'),
_buildSlideImage('assets/images/2.png'),
],

),
),
const SizedBox(height: 20),

const CategorySection(
title: "الأم والطفل",
subItem1Title: "العناية بالأم",
subItem1Image: 'assets/mother_care.png',
subItem2Title: "أغذية الطفل وأدواته",
subItem2Image: 'assets/baby_food.png',
apiQuery: "baby",
),

const CategorySection(
title: "الأدوية الشائعة",
subItem1Title: "مسكنات الألم",
subItem1Image: 'assets/care.png',
subItem2Title: "المضادات الحيوية",
subItem2Image: 'assets/care.png',
apiQuery: "medicine",
),

const SizedBox(height: 30),
],
),
),
);
}

// تحديث أداة بناء القسم العلوي لتصبح قابلة للضغط والتمرير
Widget _buildTopCategory(BuildContext context, String title, IconData icon, String query) {
return Padding(
padding: const EdgeInsets.symmetric(horizontal: 10),
child: InkWell(
onTap: () {
Navigator.push(
context,
MaterialPageRoute(builder: (_) => MedicationListScreen(categoryName: title, apiQuery: query))
);
},
child: Column(
children: [
Container(
padding: const EdgeInsets.all(15),
decoration: BoxDecoration(
color: Colors.white,
borderRadius: BorderRadius.circular(15),
boxShadow: [
BoxShadow(
color: Colors.black.withOpacity(0.05),
blurRadius: 5,
offset: const Offset(0, 2)
)
]
),
child: Icon(icon, color: Colors.red, size: 32),
),
const SizedBox(height: 8),
Text(
title,
style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold),
textAlign: TextAlign.center,
),
],
),
),
);
}

Widget _buildSlideImage(String path) {
return Container(
margin: const EdgeInsets.symmetric(horizontal: 15),
child: ClipRRect(
borderRadius: BorderRadius.circular(15),
child: Image.asset(
path,
fit: BoxFit.cover,
errorBuilder: (context, error, stackTrace) => Container(
color: Colors.grey[300],
child: const Icon(Icons.broken_image, size: 50),
),
)
),
);
}
}