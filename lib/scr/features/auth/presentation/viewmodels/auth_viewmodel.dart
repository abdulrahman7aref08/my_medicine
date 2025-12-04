// lib/src/features/auth/presentation/viewmodel/auth_viewmodel.dart

import 'package:equatable/equatable.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:my_medicine/scr/core/utils/injection_continer.dart';// افترضنا استخدام sl/get_it هنا
import 'package:my_medicine/scr/features/auth/domain/entities/user_entity.dart';
import 'package:my_medicine/scr/features/auth/domain/usecases/login_usecase.dart';
import 'package:my_medicine/scr/features/auth/domain/usecases/register_usecase.dart';
import '../../../../core/errors/failures.dart';

import 'package:my_medicine/scr/features/auth/domain/repositories/auth_repository.dart'; // ✅ استيراد AuthRepository


// -----------------------------------------------------------
// 1. تعريف حالات الـ Auth (AuthState)
// -----------------------------------------------------------

abstract class AuthState extends Equatable {
  const AuthState();
  @override
  List<Object?> get props => [];
}

// ... (AuthInitial, AuthLoading, AuthSuccess, AuthError)

class AuthInitial extends AuthState {
  const AuthInitial();
}
class AuthLoading extends AuthState {
  const AuthLoading();
}
class AuthSuccess extends AuthState {
  final UserEntity user;
  const AuthSuccess(this.user);
  @override
  List<Object?> get props => [user];
}
class AuthError extends AuthState {
  final String message;
  const AuthError(this.message);
  @override
  List<Object?> get props => [message];
}

// ✅ الحالات الجديدة المطلوبة لشاشة البداية
class AuthAuthenticated extends AuthState {
  const AuthAuthenticated();
}
class AuthUnauthenticated extends AuthState {
  const AuthUnauthenticated();
}


// -----------------------------------------------------------
// 2. تعريف الـ Provider (باستخدام Riverpod)
// -----------------------------------------------------------

// 💡 تم تغيير اسم المزود ليتوافق مع ما استخدمناه في الشاشات
/*final authStateNotifierProvider = StateNotifierProvider<AuthViewModel, AuthState>((ref) {
  // ✅ استدعاء التبعيات الجديدة من GetIt
  return AuthViewModel(
    sl<LoginUsecase>(),
    sl<RegisterUsecase>(),
    sl<AuthRepository>(),

    // 💡 يجب تعديل injection_container.dart ليزود AuthRepository أيضاً
  );
});
*/
// -----------------------------------------------------------
// 3. كلاس الـ ViewModel
// -----------------------------------------------------------

class AuthViewModel extends StateNotifier<AuthState> {
  final LoginUsecase loginUsecase;
  final RegisterUsecase registerUsecase;
  final AuthRepository authRepository; // ✅ التبعية الجديدة

  AuthViewModel(this.loginUsecase,this.registerUsecase ,this.authRepository) : super(const AuthInitial());

  // دالة تسجيل الدخول (Login)
  Future<void> login(String email, String password) async {
    state = const AuthLoading();

    final result = await loginUsecase(email: email, password: password);

    result.fold(
          (failure) {
        String errorMessage = 'حدث خطأ غير متوقع.';
        // ... (معالجة الأخطاء)
        if (failure is UnauthorizedFailure) {
          errorMessage = 'بيانات الدخول غير صحيحة، يرجى التحقق.';
        } else if (failure is NoConnectionFailure) {
          errorMessage = 'لا يوجد اتصال بالإنترنت، يرجى التحقق من الشبكة.';
        } else if (failure is ValidationFailure) {
          errorMessage = failure.message;
        } else if (failure is ServerFailure) {
          errorMessage = 'خطأ في الخادم، يرجى المحاولة لاحقاً.';
        } else if (failure is CacheFailure) {
          errorMessage = 'حدث خطأ أثناء حفظ البيانات المحلية.';
        }

        state = AuthError(errorMessage);
      },
          (user) {
        state = AuthSuccess(user);
      },
    );
  }
  // ✅ دالة تسجيل مستخدم جديد (Register)
  Future<void> register({required String fullName, required String email, required String password}) async {
    state = const AuthLoading();

    final result = await registerUsecase(
      email: email,
      password: password,
      fullName: fullName,
    );

    result.fold(
          (failure) {
        String errorMessage = 'فشل التسجيل. يرجى مراجعة البيانات.';
        if (failure is ValidationFailure) {
          errorMessage = failure.message;
        } else if (failure is ServerFailure) {
          errorMessage = 'حدث خطأ في الخادم أثناء التسجيل.';
        }
        state = AuthError(errorMessage);
      },
          (user) {
        state = AuthSuccess(user);
      },
    );
  }
  // دالة تسجيل الخروج (Logout)
  void logout() {
    // TODO: يجب استدعاء LogoutUsecase وحذف التوكن هنا
    state = const AuthUnauthenticated(); // تغيير الحالة إلى غير مسجل بعد الخروج
  }

  // ✅ الدالة الجديدة المطلوبة لشاشة البداية
  Future<void> checkAuthenticationStatus() async {
    state = const AuthLoading();

    // 2. استدعاء دالة التحقق من الـ Repository
    final isAuthenticated = await authRepository.checkAuthStatus();

    // 3. تحديث الحالة
    if (isAuthenticated) {
      state = const AuthAuthenticated();
    } else {
      state = const AuthUnauthenticated();
    }
  }
}

/*
// -----------------------------------------------------------
// 1. تعريف حالات الـ Auth (AuthState)
// -----------------------------------------------------------

abstract class AuthState extends Equatable {
  const AuthState();

  @override
  List<Object?> get props => [];
}

// أ. الحالة الأولية (قبل أي عملية)
class AuthInitial extends AuthState {
  const AuthInitial();
}

// ب. حالة التحميل (أثناء استدعاء API)
class AuthLoading extends AuthState {
  const AuthLoading();
}

// ج. حالة النجاح (تسجيل الدخول بنجاح)
class AuthSuccess extends AuthState {
  final UserEntity user;
  const AuthSuccess(this.user);

  @override
  List<Object?> get props => [user];
}

// د. حالة الفشل (عند حدوث خطأ)
class AuthError extends AuthState {
  final String message;
  const AuthError(this.message);

  @override
  List<Object?> get props => [message];
}

// -----------------------------------------------------------
// 2. تعريف الـ Provider
// -----------------------------------------------------------

final authViewModelProvider = StateNotifierProvider<AuthViewModel, AuthState>((ref) {
  // هنا نحصل على الـ Use Case من الـ Service Locator
  return AuthViewModel(sl<LoginUsecase>());
});

// -----------------------------------------------------------
// 3. كلاس الـ ViewModel
// -----------------------------------------------------------

class AuthViewModel extends StateNotifier<AuthState> {
  final LoginUsecase loginUsecase;

  // الحالة الأولية: AuthInitial
  AuthViewModel(this.loginUsecase) : super(const AuthInitial());

  // دالة تسجيل الدخول
  Future<void> login(String email, String password) async {
    // 1. وضع حالة التحميل (Loading)
    state = const AuthLoading();

    // 2. إنشاء المعاملات (LoginParams) - الإصلاح المطلوب
    final params = LoginParams(email: email, password: password);
    final result = await loginUsecase(params);

    // 3. معالجة النتيجة (Success/Failure)
    result.fold(
          (failure) {
        // فشل: نحدد رسالة الخطأ بناءً على نوع الـ Failure
        String errorMessage = 'حدث خطأ غير متوقع.';

        if (failure is UnauthorizedFailure) {
          // بيانات اعتماد غير صحيحة (من الـ Repository)
          errorMessage = 'بيانات الدخول غير صحيحة، يرجى التحقق.';
        } else if (failure is NoConnectionFailure) {
          // عدم وجود اتصال (من الـ Repository)
          errorMessage = 'لا يوجد اتصال بالإنترنت، يرجى التحقق من الشبكة.';
        } else if (failure is ValidationFailure) {
          // حقول فارغة (من الـ Usecase)
          errorMessage = failure.message;
        } else if (failure is ServerFailure) {
          // خطأ عام في الخادم (من الـ Repository)
          errorMessage = 'خطأ في الخادم، يرجى المحاولة لاحقاً.';
        } else if (failure is CacheFailure) {
          // خطأ في التخزين المحلي (نادراً ما يحدث في Login)
          errorMessage = 'حدث خطأ أثناء حفظ البيانات المحلية.';
        }

        // تحديث الحالة إلى خطأ
        state = AuthError(errorMessage);
      },
          (user) {
        // نجاح: تحديث الحالة إلى نجاح
        state = AuthSuccess(user);
      },
    );
  }

  // دالة تسجيل الخروج (logout)
  void logout() {
    // TODO: يجب استدعاء LogoutUsecase وحذف التوكن هنا
    state = const AuthInitial(); // إعادة تعيين الحالة
  }
}

*/