
import 'package:flutter/material.dart';

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("طلباتي")),
      body: ListView.builder(
        padding: const EdgeInsets.all(15),
        itemCount: 2, // مثال لطلبين
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.only(bottom: 15),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            child: Padding(
              padding: const EdgeInsets.all(15.0),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(index == 0 ? "قيد التوصيل" : "تم التسليم",
                          style: TextStyle(color: index == 0 ? Colors.orange : Colors.green, fontWeight: FontWeight.bold)),
                      Text("طلب رقم #543${index + 1}", style: const TextStyle(fontWeight: FontWeight.bold)),
                    ],
                  ),
                  const Divider(height: 25),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("2026/01/06", style: TextStyle(color: Colors.grey)),
                      Text("إجمالي المبلغ: 45.0 \$"),
                    ],
                  ),
                  const SizedBox(height: 15),
                  OutlinedButton(
                    onPressed: () {},
                    style: OutlinedButton.styleFrom(minimumSize: const Size(double.infinity, 40)),
                    child: const Text("عرض تفاصيل الطلب"),
                  )
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
