import 'package:flutter/material.dart';
import '../../data/models/product.dart';



import 'package:provider/provider.dart'; // ضروري لاستخدام context.read
import '../providers/cart_provider.dart'; // تأكد من صحة مسار ملف البروفايدر

class ProductDetailsScreen extends StatelessWidget {
  final Product product;

  const ProductDetailsScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(product.name),
        centerTitle: true,
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.share)),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            // 1. صورة المنتج
            Container(
              height: 250,
              width: double.infinity,
              color: Colors.white,
              child: product.image.startsWith('http')
                  ? Image.network(product.image, fit: BoxFit.contain)
                  : Image.asset(product.image, fit: BoxFit.contain),
            ),

            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  // 2. السعر والاسم
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "${product.price} \$",
                        style: const TextStyle(fontSize: 22, color: Color(0xFFE31E24), fontWeight: FontWeight.bold),
                      ),
                      Expanded(
                        child: Text(
                          product.name,
                          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                          textAlign: TextAlign.right,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),

                  // 3. التصنيف
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      color: const Color(0xFFE31E24).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(5),
                    ),
                    child: Text(product.category, style: const TextStyle(color: Color(0xFFE31E24))),
                  ),

                  const SizedBox(height: 20),
                  const Divider(),

                  // 4. الوصف
                  const Text("وصف المنتج", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  const Text(
                    "هذا المنتج الطبي معتمد ومطابق للمواصفات الصحية. يستخدم تحت إشراف طبي لضمان السلامة. يرجى قراءة النشرة الداخلية بعناية قبل الاستخدام.",
                    style: TextStyle(color: Colors.grey, height: 1.5),
                    textAlign: TextAlign.right,
                  ),

                  const SizedBox(height: 30),

                  // 5. زر الإضافة للسلة (المعدل)
                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        // تنفيذ عملية الإضافة في المخزن (Provider)
                        context.read<CartProvider>().addToCart(product);

                        // إظهار تنبيه للمستخدم
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text("تم إضافة ${product.name} إلى السلة"),
                            backgroundColor: Colors.green,
                            behavior: SnackBarBehavior.floating,
                            duration: const Duration(seconds: 2),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFE31E24),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      ),
                      icon: const Icon(Icons.add_shopping_cart, color: Colors.white),
                      label: const Text("إضافة إلى السلة", style: TextStyle(color: Colors.white, fontSize: 18)),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}