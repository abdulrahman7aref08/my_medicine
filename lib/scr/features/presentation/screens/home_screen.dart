import 'package:flutter/material.dart';
import 'dart:async';
import '../../../shared/widgets/category_section.dart';
import 'cart_screen.dart';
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
   if (_currentPage < 4) {
    _currentPage++;
   } else {
    _currentPage = 0;
   }
   if (_pageController.hasClients) {
    _pageController.animateToPage(
     _currentPage,
     duration: const Duration(milliseconds: 350),
     curve: Curves.easeIn,
    );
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
         // --- تم حذف زر القائمة (IconButton) من هنا بناءً على طلبك ---

         // 1. أيقونة السلة
         GestureDetector(
          onTap: () {
           Navigator.push(context, MaterialPageRoute(builder: (_) => const CartScreen()));
          },
          child: const Badge(
           label: Text('2'),
           child: Icon(Icons.shopping_basket_outlined, color: Colors.white, size: 28),
          ),
         ),

         const SizedBox(width: 15), // زيادة المسافة قليلاً بعد حذف الأيقونة

         // 2. حقل البحث
         Expanded(
          child: Container(
           height: 40,
           decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
           ),
           child: const TextField(
            textAlign: TextAlign.right,
            decoration: InputDecoration(
             hintText: 'بحث',
             prefixIcon: Icon(Icons.qr_code_scanner, color: Colors.grey, size: 20),
             suffixIcon: Icon(Icons.search, color: Colors.grey, size: 20),
             border: InputBorder.none,
             contentPadding: EdgeInsets.symmetric(vertical: 10),
            ),
           ),
          ),
         ),

         const SizedBox(width: 10),

         // 3. الشعار
         Image.asset(
          'assets/images/logo.png',
          height: 35,
          width: 35,
          errorBuilder: (context, error, stackTrace) =>
          const Icon(Icons.adjust, color: Colors.white, size: 30),
         ),
        ],
       ),
       const SizedBox(height: 5),
      ],
     ),
    ),
   ),
   body: SingleChildScrollView(
    child: Column(
     children: [
      const SizedBox(height: 20),
      SingleChildScrollView(
       scrollDirection: Axis.horizontal,
       reverse: true,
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
      SizedBox(
       height: 160,
       child: PageView(
        controller: _pageController,
        onPageChanged: (index) => setState(() => _currentPage = index),
        children: [
         _buildSlideImage('assets/images/1.png'),
         _buildSlideImage('assets/images/2.png'),
         _buildSlideImage('assets/images/3.png'),
        ],
       ),
      ),
      const SizedBox(height: 20),
      const CategorySection(
       title: "الأم والطفل",
       subItem1Title: "العناية بالأم",
       subItem1Image: 'assets/images/12.png',
       subItem2Title: "أغذية الطفل وأدواته",
       subItem2Image: 'assets/images/11.png',
       apiQuery: "baby", subItem1Icon: Icons.ice_skating, subItem2Icon:Icons.ice_skating,
      ),
      const CategorySection(
       title: "الأدوية الشائعة",
       subItem1Title: "مسكنات الألم",
       subItem1Image: 'assets/images/8.png',
       subItem2Title: "المضادات الحيوية",
       subItem2Image: 'assets/images/13.png',
       apiQuery: "medicine", subItem1Icon: Icons.ice_skating, subItem2Icon: Icons.ice_skating,
      ),
      const SizedBox(height: 30),
     ],
    ),
   ),
  );
 }

 Widget _buildTopCategory(BuildContext context, String title, IconData icon, String query) {
  return Padding(
   padding: const EdgeInsets.symmetric(horizontal: 10),
   child: InkWell(
    onTap: () {
     Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => MedicationListScreen(categoryName: title, apiQuery: query)),
     );
    },
    child: Column(
     children: [
      Container(
       padding: const EdgeInsets.all(12),
       decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
         BoxShadow(
          color: Colors.black.withOpacity(0.05),
          blurRadius: 5,
          offset: const Offset(0, 2),
         )
        ],
       ),
       child: const Icon(Icons.health_and_safety_outlined, color: Color(0xFFE31E24), size: 30),
      ),
      const SizedBox(height: 8),
      Text(
       title,
       style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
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
      child: const Icon(Icons.image_not_supported, size: 40, color: Colors.grey),
     ),
    ),
   ),
  );
 }
}