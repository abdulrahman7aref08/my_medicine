// lib/src/features/auth/data/models/user_model.dart

// 📝 الوظيفة: نموذج البيانات (Data Model). يرث من [UserEntity] ويحتوي على منطق تحويل
//    الـ JSON القادم من ERPNext إلى كيان نظيف يمكن للتطبيق التعامل معه.

import 'package:my_medicine/scr/features/auth/domain/entities/user_entity.dart';

// UserModel يمثل البيانات القادمة من مصدر خارجي (ERPNext)
class UserModel extends UserEntity {
  const UserModel({
    required super.userId,
    required super.email,
    required super.fullName,
    super.authToken, // Token ليس مطلوباً في الـ props
  });

  // ERPNext Login API غالباً يرجع بيانات المستخدم
  factory UserModel.fromJson(Map<String, dynamic> json, String token) {
    final String userId = json['user_id'] as String;

    return UserModel(
      userId: userId,
      email: json.containsKey('email') ? json['email'] as String : userId,
      fullName: json.containsKey('full_name') ? json['full_name'] as String : userId,
      authToken: token,
    );
  }

  // لتحويل الكيان إلى JSON لإرساله (في حالة الحاجة لتسجيل بيانات)
  Map<String, dynamic> toJson() {
    return {
      'user_id': userId,
      'email': email,
      'full_name': fullName,
    };
  }

  // ✅ إضافة دالة التحويل إلى Entity
  // بما أن UserModel يرث من UserEntity، يمكننا ببساطة إرجاع نفسه (this)
  UserEntity toEntity() {
    return this;
  }
}



/*
import 'package:my_medicine/scr/features/auth/domain/entities/user_entity.dart';

// UserModel لتمثيل البيانات القادمة من ERPNext
class UserModel extends UserEntity {
  const UserModel({
    required super.userId,
    required super.email,
    required super.fullName,
    super.authToken,
  });

  // ERPNext Login API غالباً يرجع بيانات المستخدم
  factory UserModel.fromJson(Map<String, dynamic> json, String token) {
    return UserModel(
      // يجب تعديل هذه المفاتيح لتطابق استجابة ERPNext بالضبط!
      userId: json['user_id'] as String,
      email: json['email'] as String,
      fullName: json['full_name'] as String,
      authToken: token,
    );
  }

  // لتحويل الكيان إلى JSON لإرساله (أو استخدامه في التسجيل)
  Map<String, dynamic> toJson() {
    return {
      'user_id': userId,
      'email': email,
      'full_name': fullName,
    };
  }
}
*/