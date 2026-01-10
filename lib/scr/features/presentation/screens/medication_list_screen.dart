
import 'package:flutter/material.dart';
import '../../models/product.dart';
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
