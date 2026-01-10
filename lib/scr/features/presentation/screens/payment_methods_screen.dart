
import 'package:flutter/material.dart';

class PaymentMethodsScreen extends StatefulWidget {
  const PaymentMethodsScreen({super.key});

  @override
  State<PaymentMethodsScreen> createState() => _PaymentMethodsScreenState();
}

class _PaymentMethodsScreenState extends State<PaymentMethodsScreen> {
  // متغير لتحديد طريقة الدفع المختارة حالياً
  String _selectedMethod = "cash";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("طرق الدفع"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "اختر طريقة الدفع المفضلة:",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),

            // خيار الدفع عند الاستلام
            _buildPaymentOption(
              id: "cash",
              title: "الدفع عند الاستلام",
              subtitle: "الدفع نقداً فور وصول الطلب",
              icon: Icons.money_outlined,
              color: Colors.green,
            ),

            // خيار البطاقة البنكية (Visa/MasterCard)
            _buildPaymentOption(
              id: "card",
              title: "بطاقة ائتمان / سحب آلي",
              subtitle: "**** **** **** 4242",
              icon: Icons.credit_card_outlined,
              color: Colors.blue,
            ),

            // خيار المحفظة الإلكترونية (مثل Apple Pay أو STC Pay)
           /* _buildPaymentOption(
              id: "wallet",
              title: "المحفظة الإلكترونية",
              subtitle: "الدفع عبر المحفظة الرقمية",
              icon: Icons.account_balance_wallet_outlined,
              color: Colors.orange,
            ),

            */

            const Spacer(),

            // زر إضافة بطاقة جديدة
            OutlinedButton.icon(
              onPressed: () {
                _showAddCardBottomSheet(context);
              },
              style: OutlinedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
                side: const BorderSide(color: Color(0xFFE31E24)),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              ),
              icon: const Icon(Icons.add, color: Color(0xFFE31E24)),
              label: const Text("إضافة بطاقة جديدة", style: TextStyle(color: Color(0xFFE31E24))),
            ),

            const SizedBox(height: 15),

            // زر تأكيد الاختيار
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFE31E24),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("تم حفظ طريقة الدفع بنجاح")),
                  );
                  Navigator.pop(context);
                },
                child: const Text("تأكيد وحفظ", style: TextStyle(color: Colors.white, fontSize: 18)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // أداة بناء عنصر خيار الدفع
  Widget _buildPaymentOption({
    required String id,
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
  }) {
    bool isSelected = _selectedMethod == id;

    return GestureDetector(
      onTap: () => setState(() => _selectedMethod = id),
      child: Container(
        margin: const EdgeInsets.only(bottom: 15),
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFFE31E24).withOpacity(0.05) : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? const Color(0xFFE31E24) : Colors.grey.shade200,
            width: 2,
          ),
        ),
        child: Row(
          children: [
            Icon(icon, color: color, size: 30),
            const SizedBox(width: 15),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  Text(subtitle, style: TextStyle(color: Colors.grey.shade600, fontSize: 13)),
                ],
              ),
            ),
            if (isSelected)
              const Icon(Icons.check_circle, color: Color(0xFFE31E24))
            else
              const Icon(Icons.circle_outlined, color: Colors.grey),
          ],
        ),
      ),
    );
  }

  // نافذة إضافة بطاقة جديدة (BottomSheet)
  void _showAddCardBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (context) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
          top: 20, left: 20, right: 20,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text("إضافة بطاقة ائتمان", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            const TextField(
              decoration: InputDecoration(labelText: "رقم البطاقة", border: OutlineInputBorder()),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 15),
            const Row(
              children: [
                Expanded(child: TextField(decoration: InputDecoration(labelText: "تاريخ الانتهاء", border: OutlineInputBorder()))),
                SizedBox(width: 15),
                Expanded(child: TextField(decoration: InputDecoration(labelText: "CVV", border: OutlineInputBorder()))),
              ],
            ),
            const SizedBox(height: 25),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFE31E24), minimumSize: const Size(double.infinity, 50)),
              onPressed: () => Navigator.pop(context),
              child: const Text("إضافة الآن", style: TextStyle(color: Colors.white)),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}