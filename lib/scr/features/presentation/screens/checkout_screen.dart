import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../providers/cart_provider.dart';
import 'payment_methods_screen.dart';

class CheckOutScreen extends StatefulWidget {
  const CheckOutScreen({super.key});

  @override
  State<CheckOutScreen> createState() => _CheckOutScreenState();
}

class _CheckOutScreenState extends State<CheckOutScreen> {
  String _savedAddress = "الرجاء إضافة عنوان للتوصيل";
  String _selectedPaymentMethod = "الدفع عند الاستلام";

  String? _selectedCity;
  String? _selectedArea;

  @override
  void initState() {
    super.initState();
    _loadInitialData();
  }

  _loadInitialData() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _savedAddress = prefs.getString('address') ?? "الرجاء إضافة عنوان للتوصيل";
    });
  }

  // --- 1. منطق العناوين المتسلسل ---

  void _showCityPicker() {
    List<String> cities = ["صنعاء", "عدن", "تعز", "إب", "حضرموت"];
    _showBottomSheet(title: "اختر المدينة", items: cities, onSelect: (city) {
      _selectedCity = city;
      Navigator.pop(context);
      _showAreaPicker();
    });
  }

  void _showAreaPicker() {
    List<String> areas = ["حي الستين", "حي حدة", "كريتر", "المنصورة", "وسط المدينة"];
    _showBottomSheet(title: "اختر الحي في $_selectedCity", items: areas, onSelect: (area) {
      _selectedArea = area;
      Navigator.pop(context);
      _showStreetPicker(); // ننتقل للمرحلة التي تدعم الكتابة اليدوية
    });
  }

  void _showStreetPicker() {
    List<String> streets = ["الشارع الرئيسي", "خلف المستشفى", "بجوار المسجد"];

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (context) => Padding(
        padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
        child: Container(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text("اختر الشارع أو اكتبه يدوياً", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const Divider(),
              // عرض القائمة الجاهزة
              ...streets.map((street) => ListTile(
                title: Text(street, textAlign: TextAlign.right),
                leading: const Icon(Icons.location_on_outlined),
                onTap: () {
                  Navigator.pop(context);
                  _finalizeAddress(street);
                },
              )).toList(),
              const Divider(),
              // خيار الكتابة اليدوية
              ListTile(
                title: const Text("كتابة عنوان مخصص...", style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold), textAlign: TextAlign.right),
                leading: const Icon(Icons.edit_note, color: Colors.blue),
                onTap: () {
                  Navigator.pop(context); // إغلاق القائمة الحالية
                  _showManualAddressInput(); // فتح نافذة الكتابة
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showManualAddressInput() {
    TextEditingController manualController = TextEditingController();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (context) => Padding(
        padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom + 20, left: 20, right: 20, top: 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text("ادخل تفاصيل الشارع/المبنى", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 15),
            TextField(
              controller: manualController,
              textAlign: TextAlign.right,
              decoration: InputDecoration(
                hintText: "مثال: شارع الستين، عمارة 5، بجوار صيدلية الخير",
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
              ),
              autofocus: true,
            ),
            const SizedBox(height: 15),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFE31E24)),
                onPressed: () {
                  if (manualController.text.isNotEmpty) {
                    Navigator.pop(context);
                    _finalizeAddress(manualController.text);
                  }
                },
                child: const Text("حفظ العنوان", style: TextStyle(color: Colors.white)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _finalizeAddress(String streetDetail) async {
    String fullAddress = "$_selectedCity - $_selectedArea - $streetDetail";
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('address', fullAddress);
    setState(() => _savedAddress = fullAddress);
  }

  // --- 2. أداة بناء النافذة المنبثقة العامة ---
  void _showBottomSheet({required String title, required List<String> items, required Function(String) onSelect}) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (context) => Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const Divider(),
            ...items.map((item) => ListTile(
              title: Text(item, textAlign: TextAlign.right),
              onTap: () => onSelect(item),
            )).toList(),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();
    const double deliveryFee = 5.0;

    return Scaffold(
      appBar: AppBar(title: const Text("تأكيد الطلب"), centerTitle: true),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            const Text("عنوان التوصيل", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            _buildSelectionTile(
              text: _savedAddress,
              icon: Icons.location_on,
              onTap: _showCityPicker,
              isPlaceholder: _savedAddress.contains("الرجاء"),
            ),

            const SizedBox(height: 25),

            const Text("طريقة الدفع", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            _buildSelectionTile(
              text: _selectedPaymentMethod,
              icon: Icons.payment_outlined,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const PaymentMethodsScreen()),
                );
              },
            ),

            const SizedBox(height: 30),
            const Divider(),
            _buildPriceRow("إجمالي المنتجات", "${cart.totalPrice.toStringAsFixed(2)} \$"),
            _buildPriceRow("رسوم التوصيل", "${deliveryFee.toStringAsFixed(2)} \$"),
            const Divider(height: 30),
            _buildPriceRow("الإجمالي النهائي", "${(cart.totalPrice + deliveryFee).toStringAsFixed(2)} \$", isTotal: true),

            const SizedBox(height: 40),

            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFE31E24)),
                onPressed: () {
                  if (_savedAddress.contains("الرجاء")) {
                    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("يرجى تحديد العنوان أولاً")));
                  } else {
                    cart.clearCart();
                    _showSuccessDialog();
                  }
                },
                child: const Text("تأكيد الطلب الآن", style: TextStyle(color: Colors.white, fontSize: 18)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // --- الأدوات المساعدة لبناء الواجهة ---

  Widget _buildSelectionTile({required String text, required IconData icon, required VoidCallback onTap, bool isPlaceholder = false}) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade300),
          color: Colors.white,
        ),
        child: Row(
          children: [
            const Icon(Icons.arrow_back_ios, size: 14, color: Colors.grey),
            const Spacer(),
            Expanded(child: Text(text, textAlign: TextAlign.right, style: TextStyle(color: isPlaceholder ? Colors.grey : Colors.black, fontSize: 15))),
            const SizedBox(width: 12),
            Icon(icon, color: const Color(0xFFE31E24)),
          ],
        ),
      ),
    );
  }

  Widget _buildPriceRow(String label, String value, {bool isTotal = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(value, style: TextStyle(fontSize: isTotal ? 20 : 16, fontWeight: isTotal ? FontWeight.bold : FontWeight.normal, color: isTotal ? Colors.red : Colors.black)),
          Text(label, style: TextStyle(fontSize: isTotal ? 18 : 16, fontWeight: isTotal ? FontWeight.bold : FontWeight.normal)),
        ],
      ),
    );
  }

  void _showSuccessDialog() {
    showDialog(
      context: context,
      // barrierDismissible: false تمنع إغلاق النافذة عند الضغط خارجها لضمان ضغط الزر
      barrierDismissible: false,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.check_circle, color: Colors.green, size: 80),
            const SizedBox(height: 20),
            const Text(
              "!تم إرسال طلبك بنجاح",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFE31E24),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
                onPressed: () {
                  // 1. إغلاق النافذة المنبثقة (Dialog) أولاً
                  Navigator.of(ctx).pop();

                  // 2. العودة لشاشة الـ MainWrapper الأساسية وتصفير كافة الصفحات فوقها
                  Navigator.of(context).pushNamedAndRemoveUntil('/', (route) => false);
                },
                child: const Text("العودة للرئيسية", style: TextStyle(color: Colors.white)),
              ),
            )
          ],
        ),
      ),
    );
  }
}