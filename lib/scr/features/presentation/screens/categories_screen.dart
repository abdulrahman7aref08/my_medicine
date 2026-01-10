import 'package:flutter/material.dart';
import 'medication_list_screen.dart';

class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({super.key});

  final List<Map<String, dynamic>> categories = const [
    {"name": "أدوية الحساسية", "icon": Icons.hd, "query": "allergy"},
    {"name": "فيتامينات", "icon": Icons.vibration, "query": "vitamin"},
    {"name": "المسكنات", "icon": Icons.medication, "query": "painkiller"},
    {"name": "العناية بالبشرة", "icon": Icons.face, "query": "skin"},
    {"name": "معدات طبية", "icon": Icons.biotech, "query": "medical device"},
    {"name": "الأم والطفل", "icon": Icons.child_care, "query": "baby"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("أقسام المنتجات")),
      body: GridView.builder(
        padding: const EdgeInsets.all(15),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2, // عنصرين في كل سطر
          childAspectRatio: 1.1,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
        ),
        itemCount: categories.length,
        itemBuilder: (context, index) {
          return InkWell(
            onTap: () {
              // عند الضغط ننتقل لشاشة المنتجات مع تمرير "كلمة البحث"
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => MedicationListScreen(
                    categoryName: categories[index]['name'],
                    apiQuery: categories[index]['query'],
                  ),
                ),
              );
            },
            child: Card(
              elevation: 2,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(categories[index]['icon'], size: 40, color: Colors.red),
                  const SizedBox(height: 10),
                  Text(categories[index]['name'], style: const TextStyle(fontWeight: FontWeight.bold)),
                ],
              ),
            ),
          );
        },
      ),
    );
  }


}