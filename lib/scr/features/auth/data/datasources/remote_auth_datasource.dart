// lib/src/features/auth/data/datasources/remote_auth_datasource.dart

import 'package:my_medicine/scr/features/auth/data/models/user_model.dart';

abstract class RemoteAuthDatasource {

  /// يتم استخدام هذه الدالة لتسجيل دخول المستخدم عبر ERPNext API
  Future<UserModel> login({required String email, required String password});

  /// يتم استخدام هذه الدالة لتسجيل مستخدم جديد
  Future<UserModel> register({required String fullName, required String email, required String password});

  // ✅ دالة جديدة: للتحقق من وجود رمز المصادقة (التوكن) محلياً
  Future<bool> hasAuthToken();

  // ✅ دالة جديدة: لمسح رمز المصادقة عند تسجيل الخروج
  Future<void> logout();
}

// 📝 الوظيفة: واجهة الـ Datasource. تحدد الدوال المطلوبة لجلب بيانات المصادقة (login, register)
//    من مصدر بعيد (في حالتنا: ERPNext).
