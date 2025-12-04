// lib/src/core/utils/injection_container.dart

import 'package:get_it/get_it.dart';
import 'package:dio/dio.dart';
import 'package:my_medicine/scr/features/auth/domain/usecases/register_usecase.dart';
import 'package:shared_preferences/shared_preferences.dart';

// استيرادات الـ Core (مكونات المرحلة 1)
import 'package:my_medicine/scr/core/network/api_service.dart';

// استيرادات ميزة المصادقة (Auth Feature)
import 'package:my_medicine/scr/features/auth/domain/repositories/auth_repository.dart';
import 'package:my_medicine/scr/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:my_medicine/scr/features/auth/domain/usecases/login_usecase.dart';
import 'package:my_medicine/scr/features/auth/data/datasources/remote_auth_datasource.dart'; // ✅ جديد: واجهة Datasource
import 'package:my_medicine/scr/features/auth/data/datasources/remote_auth_datasource_impl.dart'; // ✅ جديد: تنفيذ Datasource
import 'package:my_medicine/scr/features/auth/presentation/viewmodels/auth_viewmodel.dart'; // ✅ جديد: الـ ViewModel

final sl = GetIt.instance; // sl: Service Locator

Future<void> initCore() async {
  // --------------------------------------------------------
  // 1. Core Services & External Libraries (المرحلة 1)
  // --------------------------------------------------------

  // SharedPreferences (لتخزين التوكن محلياً)
  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerLazySingleton<SharedPreferences>(() => sharedPreferences);

  // Dio (HTTP Client)
  sl.registerLazySingleton<Dio>(() => Dio());

  // ApiService (الربط بـ ERPNext)
  sl.registerLazySingleton<ApiService>(() => ApiService(sl(), sl()));

  // --------------------------------------------------------
  // 2. Auth Feature (المرحلة 2)
  // --------------------------------------------------------

  // Presentation Layer: ViewModels
  // ✅ التصحيح: يجب حقن التبعيتين (LoginUsecase و AuthRepository)
  sl.registerFactory(() => AuthViewModel(
    sl<LoginUsecase>(),
    sl<RegisterUsecase>(),
    sl<AuthRepository>(), // ✅ التبعية الثانية المطلوبة لـ checkAuthStatus()
  ));

  // Domain Layer: Use Cases
  sl.registerFactory(() => LoginUsecase(sl())); // sl() تجلب AuthRepository
   sl.registerFactory(() => RegisterUsecase(sl()));
  // sl.registerFactory(() => LogoutUsecase(sl()));

  // Data Layer: Repository Implementation (تطبيق العقد)
  // 💡 يجب تسجيل Repository أولاً لأن UseCase و ViewModel يعتمدان عليه
  sl.registerLazySingleton<AuthRepository>(
        () => AuthRepositoryImpl(sl()), // sl() تجلب RemoteAuthDatasource
  );

  // Data Layer: Data Source Implementation
  // 💡 يجب تسجيل Datasource قبل Repository
  sl.registerLazySingleton<RemoteAuthDatasource>(
        () => RemoteAuthDatasourceImpl(sl()), // sl() تجلب ApiService
  );

  // --------------------------------------------------------
  // 3. بقية الـ Features (سنضيفها لاحقاً)
  // --------------------------------------------------------
}
