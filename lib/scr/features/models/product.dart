
class Product {
  final String id;
  final String name;
  final String image;
  final String category;
  final double price;

  Product({
    required this.id,
    required this.name,
    required this.image,
    required this.category,
    required this.price,
  });

  // المصنع (Factory) لتحويل البيانات من JSON
  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['_id'] ?? '0',
      // نجلب الاسم، وإذا لم يوجد نضع نص افتراضي
      name: json['product_name'] ?? 'منتج طبي عام',
      // نجلب الصورة، وإذا لم توجد نضع صورة تعبيرية من الإنترنت
      image: json['image_url'] ?? 'https://cdn-icons-png.flaticon.com/512/4320/4320337.png',
      // نجلب القسم ونأخذ أول كلمة منه فقط للتجميل
      category: (json['categories'] as String? ?? 'أدوية').split(',').first,
      // الـ API مجاني لا يوفر أسعار، لذا نضع سعراً عشوائياً للمشروع
      price: 25.0,
    );
  }
}
