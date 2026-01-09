
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../data/models/product.dart';

class ApiProvider {
  // دالة جلب المنتجات حسب نص البحث (مثلاً: vitamin)
  Future<List<Product>> fetchProducts(String query) async {
    // الرابط الأساسي للـ API مع الفلاتر (جلب 15 منتج فقط)
    final String url =
        'https://world.openfoodfacts.org/cgi/search.pl?search_terms=$query&json=true&page_size=15';

    try {
      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        // فك تشفير البيانات
        final data = json.decode(response.body);
        final List productsData = data['products'];

        // تحويل القائمة من JSON إلى قائمة Product Objects
        return productsData.map((item) => Product.fromJson(item)).toList();
      } else {
        throw Exception("فشل الاتصال بالسيرفر");
      }
    } catch (e) {
      print("حدث خطأ أثناء جلب البيانات: $e");
      return []; // إرجاع قائمة فارغة لتجنب تعليق التطبيق
    }
  }
}
