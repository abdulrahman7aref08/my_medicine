// lib/src/features/auth/presentation/providers/auth_providers.dart

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:my_medicine/scr/core/utils/injection_continer.dart'; // استيراد sl
import 'package:my_medicine/scr/features/auth/presentation/viewmodels/auth_viewmodel.dart';

// 💡 يمكن حذف authViewModelProvider إذا لم تستخدمه، لكن سنحتفظ به للتنظيم

// 1. تعريف Provider الـ AuthViewModel (للوصول للكائن نفسه، غير ضروري لـ StateNotifier)
final authViewModelProvider = Provider<AuthViewModel>((ref) {
  // 💡 إذا كنت تستخدم GetIt كـ Factory، فهذا جيد
  return sl<AuthViewModel>();
});

// 2. مزود حالة (State) الـ ViewModel
final authStateNotifierProvider = StateNotifierProvider<AuthViewModel, AuthState>((ref) {
  // ✅ التصحيح: يجب أن يتم استدعاء sl<AuthViewModel>() بنفس الطريقة التي تم بها تسجيله
  //   في injection_container.dart لضمان حقن كل التبعيات (LoginUsecase و AuthRepository).
  //   سنفترض أن sl<AuthViewModel>() يتولى حل التبعيات داخلياً.
  return sl<AuthViewModel>();
});