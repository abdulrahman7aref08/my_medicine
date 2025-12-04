// lib/src/features/auth/data/repositories/auth_repository_impl.dart

import 'package:dartz/dartz.dart';
import 'package:my_medicine/scr/core/errors/exceptions.dart';// نحتاجها لالتقاطها
import 'package:my_medicine/scr/core/errors/failures.dart';// نحتاجها للتحويل إليها
import 'package:my_medicine/scr/core/network/api_service.dart';
import 'package:my_medicine/scr/features/auth/data/models/user_model.dart';
import 'package:my_medicine/scr/features/auth/domain/entities/user_entity.dart';
import 'package:my_medicine/scr/features/auth/domain/repositories/auth_repository.dart';
import 'package:my_medicine/scr/core/constants/api_endpoints.dart'; // لروابط الـ API
import 'package:my_medicine/scr/features/auth/data/datasources/remote_auth_datasource.dart'; //// 💡 التبعية الجديدة

class AuthRepositoryImpl implements AuthRepository {

  final RemoteAuthDatasource remoteDatasource;
  // ملاحظة: يُفضل استخدام LocalAuthDatasource هنا أيضاً للتعامل مع التخزين المحلي للتوكن/البيانات

  AuthRepositoryImpl(this.remoteDatasource);

  @override
  Future<Either<Failure, UserEntity>> login(String email, String password) async {
    try {
      final userModel = await remoteDatasource.login(email: email, password: password);

      // ✅ تصحيح: التحويل من Model (Data Layer) إلى Entity (Domain Layer)
      return Right(userModel.toEntity());

    } on UnauthorizedException catch (e) {
      return Left(UnauthorizedFailure(e.message));
    } on NoConnectionException catch (e) {
      return Left(NoConnectionFailure(e.message));
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    } on Exception catch (e) {
      return Left(ServerFailure('حدث خطأ غير متوقع: ${e.toString()}'));
    }
  }

  // ✅ تم تفعيل تنفيذ دالة REGISTER
  @override
  Future<Either<Failure, UserEntity>> register(String email, String password, String fullName) async {
    try {
      // 1. استدعاء مصدر البيانات البعيد
      final userModel = await remoteDatasource.register(fullName: fullName, email: email, password: password);

      // 2. التحويل من Model إلى Entity
      return Right(userModel.toEntity());

    } on UnauthorizedException catch (e) {
      return Left(UnauthorizedFailure(e.message));
    } on NoConnectionException catch (e) {
      return Left(NoConnectionFailure(e.message));
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } on Exception catch (e) {
      return Left(ServerFailure('فشل في التسجيل: ${e.toString()}'));
    }
  }

  // تنفيذ دالة LOGOUT
  @override
  Future<Either<Failure, void>> logout() async {
    try {
      // 💡 يجب أن تقوم هذه الدالة بتنظيف التوكن محلياً أيضاً
      await remoteDatasource.logout();
      return const Right(null);
    } on Exception catch (e) {
      return Left(ServerFailure('فشل في تسجيل الخروج: ${e.toString()}'));
    }
  }

  // ✅ تنفيذ دالة CHECK_AUTH_STATUS
  @override
  Future<bool> checkAuthStatus() async {
    try {
      // نعتمد على الـ Datasource (يفضل المحلي) للتحقق من وجود التوكن
      return await remoteDatasource.hasAuthToken();
    } on Exception {
      // في حالة حدوث أي خطأ، نفترض أن المستخدم غير مسجل
      return false;
    }
  }
}

/*
class AuthRepositoryImpl implements AuthRepository {

  final RemoteAuthDatasource remoteDatasource;

  AuthRepositoryImpl(this.remoteDatasource);

  @override
  Future<Either<Failure, UserEntity>> login(String email, String password) async {
    try {
      final userModel = await remoteDatasource.login(email: email, password: password);

      return Right(userModel);

    } on UnauthorizedException catch (e) {
      return Left(UnauthorizedFailure(e.message));
    } on NoConnectionException catch (e) {
      return Left(NoConnectionFailure(e.message));
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    } on Exception catch (e) {
      return Left(ServerFailure('حدث خطأ غير متوقع: ${e.toString()}'));
    }
  }

  // تنفيذ دالة REGISTER
  @override
  Future<Either<Failure, UserEntity>> register(String email, String password, String fullName) async {
    try {
      // 💡 يجب استدعاء remoteDatasource.register() هنا بعد تنفيذه.
      throw const ServerException('دالة التسجيل غير مطبقة حالياً في الـ Datasource.');
      // final userModel = await remoteDatasource.register(fullName: fullName, email: email, password: password);
      // return Right(userModel);
    } on Exception catch (e) {
      return Left(ServerFailure('فشل في التسجيل: ${e.toString()}'));
    }
  }

  // تنفيذ دالة LOGOUT
  @override
  Future<Either<Failure, void>> logout() async {
    try {
      await remoteDatasource.logout();
      return const Right(null);
    } on Exception catch (e) {
      return Left(ServerFailure('فشل في تسجيل الخروج: ${e.toString()}'));
    }
  }

  // ✅ تنفيذ دالة CHECK_AUTH_STATUS الجديدة
  @override
  Future<bool> checkAuthStatus() async {
    try {
      // 💡 نعتمد على الـ Datasource للتحقق من وجود التوكن
      // يجب أن تكون دالة hasAuthToken() موجودة في RemoteAuthDatasource
      return await remoteDatasource.hasAuthToken();
    } on Exception {
      // في حالة حدوث أي خطأ أثناء قراءة التوكن (مثل CacheException)، نفترض عدم وجود مصادقة
      return false;
    }
  }
}
*/