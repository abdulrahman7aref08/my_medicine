// lib/src/features/auth/domain/usecases/register_usecase.dart

import 'package:dartz/dartz.dart';
import 'package:my_medicine/scr/core/errors/failures.dart';
import 'package:my_medicine/scr/features/auth/domain/entities/user_entity.dart';
import 'package:my_medicine/scr/features/auth/domain/repositories/auth_repository.dart';

class RegisterUsecase {

  final AuthRepository repository;

  RegisterUsecase(this.repository);// دالة بناء (constrator)
  // ...
  Future<Either<Failure, UserEntity>> call({
    required String email,
    required String password,
    required String fullName,
    // اضافة باقي البرامترات (الهاتف و الجنس )
  }) async {

    // 1. منطق العمل: التحقق من طول كلمة المرور
    if (password.length < 8) {
      // ✅ الإصلاح: استخدام ValidationFailure وتمرير الرسالة موضعيًا
      return Left(ValidationFailure('يجب أن تكون كلمة المرور 8 أحرف على الأقل'));
    }

    // 2. استدعاء دالة المستودع
    return await repository.register(email, password, fullName);
  }
}


//​تتبع نفس النمط، حيث تقوم بتغليف استدعاء دالة التسجيل من المستودع:
//يغلف عملية التسجيل ويحتوي على منطق عمل بسيط (التحقق من طول كلمة المرور).