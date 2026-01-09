
import 'package:flutter/material.dart';
import '../../data/models/product.dart';


class CartProvider with ChangeNotifier {
  // خريطة لتخزين المنتجات مع كمياتها (المفتاح هو ID المنتج والقيمة هي كائن يحتوي المنتج والكمية)
  final Map<String, CartItem> _items = {};

  Map<String, CartItem> get items => _items;

  // حساب إجمالي عدد العناصر في السلة (الكميات الإجمالية)
  int get itemCount => _items.length;

  // حساب السعر الإجمالي لكافة المنتجات في السلة
  double get totalPrice {
    double total = 0.0;
    _items.forEach((key, cartItem) {
      total += cartItem.product.price * cartItem.quantity;
    });
    return total;
  }

  // إضافة منتج إلى السلة
  void addToCart(Product product) {
    if (_items.containsKey(product.id)) {
      // إذا كان المنتج موجوداً مسبقاً، نزيد الكمية فقط
      _items.update(
        product.id,
            (existingItem) => CartItem(
          product: existingItem.product,
          quantity: existingItem.quantity + 1,
        ),
      );
    } else {
      // إذا كان منتجاً جديداً، نضيفه للسلة بكمية 1
      _items.putIfAbsent(
        product.id,
            () => CartItem(product: product, quantity: 1),
      );
    }
    notifyListeners(); // إشعار الواجهات بالتغيير لتحديث نفسها
  }

  // تقليل كمية منتج أو حذفه إذا وصلت الكمية لـ 1
  void removeSingleItem(String productId) {
    if (!_items.containsKey(productId)) return;

    if (_items[productId]!.quantity > 1) {
      _items.update(
        productId,
            (existingItem) => CartItem(
          product: existingItem.product,
          quantity: existingItem.quantity - 1,
        ),
      );
    } else {
      _items.remove(productId);
    }
    notifyListeners();
  }

  // حذف المنتج تماماً من السلة بغض النظر عن الكمية
  void removeItem(String productId) {
    _items.remove(productId);
    notifyListeners();
  }

  // مسح السلة بالكامل (مثلاً بعد إتمام عملية الشراء)
  void clearCart() {
    _items.clear();
    notifyListeners();
  }
}

// كلاس مساعد لتمثيل العنصر داخل السلة (المنتج + الكمية)
class CartItem {
  final Product product;
  final int quantity;

  CartItem({
    required this.product,
    this.quantity = 1,
  });
}