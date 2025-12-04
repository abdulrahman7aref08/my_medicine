// lib/src/features/auth/data/datasources/remote_auth_datasource_impl.dart

// ⚙️ الوظيفة: التنفيذ الفعلي لواجهة RemoteAuthDatasource.
//    تستخدم [ApiService] لإرسال طلب POST إلى مسار ERPNext للمصادقة، وتقوم بتحويل الاستجابة إلى [UserModel] وحفظ التوكن.

// لا نحتاج لاستيراد Exceptions هنا، لأنها يتم رميها من ApiService
// وسيتم التقاطها في طبقة المستودع.


import 'package:my_medicine/scr/core/constants/api_endpoints.dart';
import 'package:my_medicine/scr/core/network/api_service.dart';// 💡 الاعتماد على ApiService
import 'package:my_medicine/scr/features/auth/data/datasources/remote_auth_datasource.dart';
import 'package:my_medicine/scr/features/auth/data/models/user_model.dart';
import 'package:my_medicine/scr/core/errors/exceptions.dart';

class RemoteAuthDatasourceImpl implements RemoteAuthDatasource {
  final ApiService apiService;

  RemoteAuthDatasourceImpl(this.apiService);

  @override
  Future<UserModel> login({required String email, required String password}) async {
    try {
      final response = await apiService.post(
        ApiEndpoints.login,
        data: {
          'usr': email, // حقل المستخدم في ERPNext
          'pwd': password, // حقل كلمة المرور في ERPNext
        },
      );

      // 1. استخلاص التوكن من استجابة ERPNext
      final String apiKey = response['api_key'] as String;
      final String apiSecret = response['api_secret'] as String;
      final String token = '$apiKey:$apiSecret';

      // 2. حفظ التوكن (عبر ApiService)
      await apiService.saveAuthToken(token);

      // 3. بناء الـ UserModel من الاستجابة وتمرير التوكن المجمع
      return UserModel.fromJson(response, token);

    } catch (e) {
      rethrow;
    }
  }

  /*@override
  Future<UserModel> register({required String fullName, required String email, required String password}) {
    throw UnimplementedError();
  }*/

  @override
  Future<UserModel> register({required String fullName, required String email, required String password})async {
     try{
     final response = await apiService.post(
      ApiEndpoints.register,
      data:{
       'full_name':fullName,
       'email':email,
       'password':password,
      },
     );

     UserModel.fromJson(response,'success');//'success'كتوكن مؤقت

     }
        catch(e){
        rethrow;
        }
    throw UnimplementedError();
  }

  // ✅ تنفيذ دالة LOGOUT (مسح التوكن)
  @override
  Future<void> logout() async {
    // استخدام دالة ApiService لمسح التوكن من الذاكرة المحلية
    await apiService.clearAuthToken();
  }

  // ✅ إضافة وتنفيذ دالة HAS_AUTH_TOKEN
  @override
  Future<bool> hasAuthToken() async {
    // 💡 نعتمد على ApiService للتحقق من وجود التوكن في الذاكرة المحلية
    // يجب أن تكون دالة hasAuthToken() موجودة في كلاس ApiService لديك
    return await apiService.hasAuthToken();
  }
}
