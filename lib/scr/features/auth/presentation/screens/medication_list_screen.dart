/*
import 'package:flutter/material.dart';
import '../../data/models/product.dart';
import '../providers/api_provider.dart';
import 'medicine_detils.dart';// استيراد شاشة التفاصيل للانتقال إليها


class ProductListScreen extends StatelessWidget {
  final String categoryName;
  final String apiQuery;

  const ProductListScreen({
    super.key,
    required this.categoryName,
    required this.apiQuery
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(categoryName),
        centerTitle: true,
      ),
      body: FutureBuilder<List<Product>>(
        // استدعاء الـ API بناءً على الكلمة الممرة (مثل: vitamin أو medicine)
        future: ApiProvider().fetchProducts(apiQuery),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator(color: Colors.red));
          } else if (snapshot.hasError) {
            return const Center(child: Text("حدث خطأ في الاتصال"));
          } else if (snapshot.data == null || snapshot.data!.isEmpty) {
            return const Center(child: Text("لا توجد منتجات حالياً في هذا القسم"));
          }

          final products = snapshot.data!;

          return ListView.builder(
            itemCount: products.length,
            padding: const EdgeInsets.symmetric(vertical: 10),
            itemBuilder: (context, index) {
              final product = products[index];

              // استخدام InkWell لجعل البطاقة كاملة قابلة للضغط
              return InkWell(
                onTap: () {
                  // الانتقال إلى شاشة التفاصيل مع تمرير بيانات المنتج المختار
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ProductDetailsScreen(product: product),
                    ),
                  );
                },
                child: Card(
                  margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  elevation: 2,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(10),
                    // عرض صورة المنتج مع معالجة الخطأ في حال لم تتوفر الصورة
                    leading: Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade100,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Image.network(
                        product.image,
                        fit: BoxFit.contain,
                        errorBuilder: (context, error, stackTrace) =>
                        const Icon(Icons.medication, color: Colors.red, size: 30),
                      ),
                    ),
                    title: Text(
                      product.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                      textAlign: TextAlign.right,
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(product.category, style: const TextStyle(fontSize: 12, color: Colors.grey)),
                        const SizedBox(height: 5),
                        Text(
                          "${product.price} \$",
                          style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                    // زر إضافة سريع للسلة (لا يعطل الـ onTap الخاصة بالـ ListTile)
                    trailing: IconButton(
                      icon: const Icon(Icons.add_shopping_cart, color: Colors.red),
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text("تم إضافة ${product.name} للسلة")),
                        );
                      },
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

 */

import 'package:flutter/material.dart';
import '../../data/models/product.dart';
import '../providers/api_provider.dart';
import 'medicine_detils.dart';// استيراد شاشة التفاصيل للانتقال إليها

class MedicationListScreen extends StatelessWidget {
  final String apiQuery;     // الكلمة التي سنبحث عنها في الـ API
  final String categoryName; // الاسم الذي سيظهر في العنوان

  const MedicationListScreen({
    super.key,
    required this.apiQuery,
    required this.categoryName,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(categoryName), // عرض اسم القسم المختار
        centerTitle: true,
      ),
      // استخدام FutureBuilder لإدارة حالة جلب البيانات (متطلب إدارة الحالة)
      body: FutureBuilder<List<Product>>(
        future: ApiProvider().fetchProducts(apiQuery),
        builder: (context, snapshot) {
          // 1. حالة التحميل
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator(color: Colors.red));
          }
          // 2. حالة الخطأ (مثل انقطاع الإنترنت)
          else if (snapshot.hasError) {
            return Center(child: Text("حدث خطأ: ${snapshot.error}"));
          }
          // 3. حالة عدم وجود بيانات
          else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text("لا توجد منتجات في هذا القسم حالياً"));
          }

          // 4. حالة النجاح (عرض القائمة)
          final products = snapshot.data!;
          return ListView.builder(
            padding: const EdgeInsets.all(10),
            itemCount: products.length,
            itemBuilder: (context, index) {
              final product = products[index];
              return _buildProductCard(context, product);
            },
          );
        },
      ),
    );
  }

  // بناء بطاقة المنتج بشكل احترافي ومتجاوب
  Widget _buildProductCard(BuildContext context, Product product) {
    return Card(
      margin: const EdgeInsets.only(bottom: 15),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      elevation: 3,
      child: InkWell(
        onTap: () {
          // الانتقال لصفحة التفاصيل عند الضغط على المنتج
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ProductDetailsScreen(product: product),
            ),
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Row(
            children: [
              // زر الإضافة للسلة سريعاً
              const Icon(Icons.add_shopping_cart, color: Colors.red),
              const SizedBox(width: 10),
              // معلومات المنتج
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      product.name,
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                      textAlign: TextAlign.right,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 5),
                    Text(
                      "${product.price} \$",
                      style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 15),
              // صورة المنتج من الـ API
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.network(
                  product.image,
                  width: 80,
                  height: 80,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => const Icon(Icons.broken_image, size: 50),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
