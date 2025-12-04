// lib/src/features/auth/domain/repositories/auth_repository.dart

import 'package:dartz/dartz.dart';
import 'package:my_medicine/scr/core/errors/failures.dart';
import 'package:my_medicine/scr/features/auth/domain/entities/user_entity.dart';

abstract class AuthRepository {
  /// دالة تسجيل الدخول: ترجع UserEntity أو Failure
  Future<Either<Failure, UserEntity>> login(String email, String password);

  /// دالة التسجيل
  Future<Either<Failure, UserEntity>> register(String email, String password, String fullName);

  /// دالة تسجيل الخروج
  Future<Either<Failure, void>> logout();

  // ✅ تمت الإضافة/التأكيد: التحقق من حالة المصادقة
  /// التحقق من وجود Token أو بيانات مستخدم محفوظة محلياً
  Future<bool> checkAuthStatus();
}


/*
abstract class AuthRepository {
  // دالة تسجيل الدخول: ترجع UserEntity أو Failure
  Future<Either<Failure, UserEntity>> login(String email, String password);

  // دالة التسجيل
  Future<Either<Failure, UserEntity>> register(String email, String password, String fullName);

  // دالة تسجيل الخروج
  Future<Either<Failure, void>> logout();
}
*/