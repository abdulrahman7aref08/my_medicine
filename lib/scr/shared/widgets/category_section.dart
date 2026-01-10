
import 'package:flutter/material.dart';
import '../../features/presentation/screens/medication_list_screen.dart';

class CategorySection extends StatelessWidget {
  final String title;
  final String subItem1Title;
  final String subItem1Image;
  final String subItem2Title;
  final String subItem2Image;
  final String apiQuery;

  const CategorySection({
    super.key,
    required this.title,
    required this.subItem1Title,
    required this.subItem1Image,
    required this.subItem2Title,
    required this.subItem2Image,
    required this.apiQuery, required IconData subItem1Icon, required IconData subItem2Icon,
  });



  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 25),
      padding: const EdgeInsets.symmetric(horizontal: 15),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(
                icon: const Icon(Icons.arrow_circle_left_outlined, color: Colors.red, size: 30),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => MedicationListScreen(categoryName: title, apiQuery: apiQuery),
                    ),
                  );
                },
              ),
              Text(title, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 15),
          Row(
            children: [
              Expanded(child: _buildSquareCard(context, subItem1Title, subItem1Image, apiQuery)),
              const SizedBox(width: 12),
              Expanded(child: _buildSquareCard(context, subItem2Title, subItem2Image, apiQuery)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSquareCard(BuildContext context, String title, String imagePath, String query) {
    return InkWell(
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => MedicationListScreen(categoryName: title, apiQuery: query))),
      child: Container(
        height: 180,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 5))],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(color: Colors.red[50], shape: BoxShape.circle),
              child: Image.asset(imagePath, height: 70, errorBuilder: (c, e, s) => const Icon(Icons.image_not_supported, size: 50, color: Colors.grey)),
            ),
            const SizedBox(height: 12),
            Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13), textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}
