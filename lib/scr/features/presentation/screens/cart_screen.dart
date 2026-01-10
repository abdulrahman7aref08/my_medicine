import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';
import 'checkout_screen.dart'; // تأكد من صحة المسار لديك

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();
    final cartItems = cart.items.values.toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text("سلة المشتريات"),
        centerTitle: true,
        elevation: 0,
        actions: [
          if (cart.items.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.delete_sweep, color: Colors.red),
              onPressed: () => _showDeleteDialog(context, cart),
            )
        ],
      ),
      body: cart.items.isEmpty
          ? _buildEmptyCart()
          : Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: cart.items.length,
              itemBuilder: (context, index) {
                final cartItem = cartItems[index];
                final product = cartItem.product;

                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Row(
                      children: [
                        // 1. التحكم بالكمية (عرض ثابت لا يسبب مشكلة)
                        Column(
                          children: [
                            IconButton(
                              onPressed: () => cart.addToCart(product),
                              icon: const Icon(Icons.add_circle_outline, color: Colors.green),
                              constraints: const BoxConstraints(), // لتقليل المساحة الفارغة
                              padding: EdgeInsets.zero,
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(vertical: 4),
                              child: Text(
                                "${cartItem.quantity}",
                                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                              ),
                            ),
                            IconButton(
                              onPressed: () => cart.removeSingleItem(product.id),
                              icon: const Icon(Icons.remove_circle_outline, color: Colors.red),
                              constraints: const BoxConstraints(),
                              padding: EdgeInsets.zero,
                            ),
                          ],
                        ),

                        const SizedBox(width: 10),

                        // 2. معلومات المنتج - هنا تم استخدام Expanded لجعلها متجاوبة
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                product.name,
                                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                                maxLines: 1, // حماية: لا يتجاوز سطر واحد
                                overflow: TextOverflow.ellipsis, // وضع نقاط إذا كان طويلاً
                                textAlign: TextAlign.right,
                              ),
                              const SizedBox(height: 5),
                              Text(
                                "${(product.price * cartItem.quantity).toStringAsFixed(2)} \$",
                                style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold, fontSize: 15),
                                textAlign: TextAlign.right,
                              ),
                              Text(
                                "سعر الوحدة: ${product.price} \$",
                                style: const TextStyle(color: Colors.grey, fontSize: 11),
                                textAlign: TextAlign.right,
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(width: 10),

                        // 3. صورة المنتج (تحديد عرض ثابت يمنع التمدد العشوائي)
                        Container(
                          width: 70,
                          height: 70,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color: Colors.grey.shade50,
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: product.image.startsWith('http')
                                ? Image.network(product.image, fit: BoxFit.cover)
                                : Image.asset(product.image, fit: BoxFit.cover),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          _buildOrderSummary(context, cart),
        ],
      ),
    );
  }
  // ملخص السعر في الأسفل
  Widget _buildOrderSummary(BuildContext context, CartProvider cart) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [BoxShadow(color: Colors.grey.shade300, blurRadius: 10, offset: const Offset(0, -2))],
        borderRadius: const BorderRadius.vertical(top: Radius.circular(25)),
      ),
      child: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "${cart.totalPrice.toStringAsFixed(2)} \$",
                  style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFFE31E24)),
                ),
                const Text(
                  "إجمالي السلة",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFE31E24),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                onPressed: () {
                  // الانتقال لصفحة إتمام الطلب والتوصيل
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const CheckOutScreen()),
                  );
                },
                child: const Text(
                  "إتمام الشراء",
                  style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // واجهة السلة الفارغة
  Widget _buildEmptyCart() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.shopping_cart_outlined, size: 120, color: Colors.grey.shade300),
          const SizedBox(height: 20),
          const Text(
            "سلة المشتريات فارغة",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.grey),
          ),
          const SizedBox(height: 10),
          const Text("ابدأ بإضافة بعض المنتجات الطبية الآن"),
        ],
      ),
    );
  }

  // نافذة تأكيد حذف السلة بالكامل
  void _showDeleteDialog(BuildContext context, CartProvider cart) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text("تنبيه", textAlign: TextAlign.right),
        content: const Text("هل تريد إفراغ سلة المشتريات بالكامل؟", textAlign: TextAlign.right),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text("إلغاء")),
          TextButton(
            onPressed: () {
              cart.clearCart();
              Navigator.pop(ctx);
            },
            child: const Text("نعم، إفراغ", style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}