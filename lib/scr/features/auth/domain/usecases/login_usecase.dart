// lib/src/features/auth/domain/usecases/login_usecase.dart

import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

// lib/src/features/auth/domain/usecases/login_usecase.dart

import 'package:dartz/dartz.dart';
import 'package:my_medicine/scr/core/errors/failures.dart';
import 'package:my_medicine/scr/features/auth/domain/entities/user_entity.dart';
import 'package:my_medicine/scr/features/auth/domain/repositories/auth_repository.dart';

class LoginUsecase {
  final AuthRepository repository;

  // حقن المستودع عبر الـ Constructor
  LoginUsecase(this.repository);

  // استخدام دالة 'call' يجعل الكلاس قابلاً للاستدعاء كدالة
  Future<Either<Failure, UserEntity>> call({
    required String email,
    required String password,
  }) async {
    // 1. يمكن إضافة منطق تحقق أساسي (Validation) هنا إذا لزم الأمر

    // 2. استدعاء دالة المستودع وإرجاع النتيجة مباشرة
    return await repository.login(email, password);
  }
}


// ​مهمة هذه الفئة هي أخذ بيانات الدخول وتمريرها إلى المستودع، والتعامل مع نتيجة Either وإرجاعها.

/*
import 'package:my_medicine/scr/core/errors/failures.dart';
import 'package:my_medicine/scr/features/auth/domain/entities/user_entity.dart';
import 'package:my_medicine/scr/features/auth/domain/repositories/auth_repository.dart';
import 'package:my_medicine/scr/core/errors/exceptions.dart';

// 1. فئة المعاملات (Parameters)
// تجعل دالة call أنظف وأسهل في القراءة عند تمرير المعاملات.
class LoginParams extends Equatable {
  final String email;
  final String password;

  const LoginParams({required this.email, required this.password});

  @override
  List<Object> get props => [email, password];
}


// 2. فئة حالة الاستخدام (Usecase)
class LoginUsecase {
  final AuthRepository repository;

  // حقن الـ Repository
  LoginUsecase(this.repository);

  // استخدام فئة LoginParams في دالة call
  Future<Either<Failure, UserEntity>> call(LoginParams params) async {

    // 💡 منطق عمل Usecase: التحقق الأولي من البيانات
    if (params.email.isEmpty || params.password.isEmpty) {
      // إرجاع ValidationFailure (التي أضفناها في failures.dart)
      return Left(const ValidationFailure('البريد الإلكتروني وكلمة المرور مطلوبان.'));
    }

    // استدعاء الـ Repository.
    // يتم تمرير مهمة التعامل مع أخطاء الشبكة والخادم إلى طبقة الـ Repository (AuthRepositoryImpl).
    return await repository.login(params.email, params.password);
  }
}

*/