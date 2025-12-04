import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:my_medicine/scr/core/constants/api_endpoints.dart';
import 'package:my_medicine/scr/core/errors/exceptions.dart';




class ApiService {
  final Dio _dio;
  final SharedPreferences _prefs;

  static const String _authTokenKey = 'authToken';

  ApiService(this._dio, this._prefs) {
    _dio.options.baseUrl = ApiEndpoints.baseUrl;
    _dio.options.connectTimeout = const Duration(seconds: 15);
    _dio.options.receiveTimeout = const Duration(seconds: 15);

    // 1. إضافة Interceptor لإرسال التوكن مع كل طلب
    _dio.interceptors.add(InterceptorsWrapper(
        onRequest: (options, handler) async {
          // ✅ استخدام الدالة الجديدة للحصول على التوكن
          final token = await getAuthToken();

          if (token != null && options.path != ApiEndpoints.login) {
            // إضافة التوكن كـ Header (صيغة Token <token>)
            options.headers['Authorization'] = 'Token $token';
          }
          return handler.next(options);
        },
        // هنا نستخدم الدالة الموحدة لمعالجة الأخطاء
        onError: (e, handler) {
          // نمرر الخطأ إلى الدالة ونطلب من Dio معالجة الخطأ المحول
          return handler.next(_handleDioError(e));
        }
    ));
  }

  // --------------------------------------------------------------------
  // دوال الحفظ والتوكن (مهمة لـ Authentication)
  // --------------------------------------------------------------------

  // ✅ دالة جديدة: جلب التوكن من الذاكرة المحلية
  Future<String?> getAuthToken() async {
    try {
      return _prefs.getString(_authTokenKey);
    } catch (e) {
      // إذا فشل الجلب، نعيده null
      return null;
    }
  }

  // ✅ دالة جديدة: التحقق من وجود التوكن
  @override
  Future<bool> hasAuthToken() async {
    // التحقق ببساطة من أن التوكن موجود وليس فارغاً
    final token = await getAuthToken();
    return token != null && token.isNotEmpty;
  }

  Future<void> saveAuthToken(String token) async {
    // نستخدم try-catch للتعامل مع أي فشل في الحفظ المحلي
    try {
      await _prefs.setString(_authTokenKey, token);
    } catch (e) {
      throw const CacheException('فشل في حفظ رمز الوصول محلياً.');
    }
  }

  Future<void> clearAuthToken() async {
    try {
      await _prefs.remove(_authTokenKey);
    } catch (e) {
      throw const CacheException('فشل في حذف رمز الوصول محلياً.');
    }
  }

  // --------------------------------------------------------------------
  // دوال CRUD الأساسية (للتواصل مع ERPNext)
  // --------------------------------------------------------------------

  Future<Map<String, dynamic>> get(String path, {Map<String, dynamic>? queryParameters}) async {
    try {
      final response = await _dio.get(path, queryParameters: queryParameters);
      return response.data as Map<String, dynamic>;
    } catch (e) {
      rethrow;
    }
  }

  Future<Map<String, dynamic>> post(String path, {required Map<String, dynamic> data}) async {
    try {
      final response = await _dio.post(path, data: data);
      return response.data as Map<String, dynamic>;
    } catch (e) {
      rethrow;
    }
  }

  Future<Map<String, dynamic>> put(String path, {required Map<String, dynamic> data}) async {
    try {
      final response = await _dio.put(path, data: data);
      return response.data as Map<String, dynamic>;
    } catch (e) {
      rethrow;
    }
  }

  Future<void> delete(String path) async {
    try {
      await _dio.delete(path);
    } catch (e) {
      rethrow;
    }
  }

  // --------------------------------------------------------------------
  // دالة معالجة الأخطاء الموحدة والمعدلة
  // --------------------------------------------------------------------

  DioException _handleDioError(DioException e) {
    // 1. التعامل مع أخطاء الاتصال
    if (e.type == DioExceptionType.connectionError || e.response == null) {
      throw const NoConnectionException('يرجى التحقق من اتصال الإنترنت أو عنوان الخادم.');
    }

    final statusCode = e.response!.statusCode;
    String errorMessage = 'حدث خطأ غير متوقع ($statusCode).';

    // 2. محاولة استخلاص رسالة الخطأ من استجابة ERPNext
    if (e.response!.data is Map) {
      final responseData = e.response!.data as Map<String, dynamic>;
      if (responseData.containsKey('message')) {
        errorMessage = responseData['message'].toString();
      }
    }

    // 3. رمي الاستثناءات المخصصة بناءً على كود الحالة
    if (statusCode == 401 || statusCode == 403) {
      throw UnauthorizedException(errorMessage);
    }

    if (statusCode == 404) {
      throw NotFoundException(errorMessage);
    }

    // 4. رمي خطأ الخادم العام لبقية الحالات
    throw ServerException(errorMessage);
  }
}



// 🚀 الوظيفة: نواة الاتصال بالشبكة (HTTP/Dio). مسؤول عن إرسال الطلبات،
//    إدارة التوكن (حفظه وإرساله في الـ Header للطلبات اللاحقة)، وتوحيد معالجة الأخطاء القادمة من ERPNext.
