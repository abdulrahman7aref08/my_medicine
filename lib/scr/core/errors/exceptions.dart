// lib/src/core/errors/exceptions.dart

// فئة أساسية عامة لكل الاستثناءات التي يمكن أن تحدث في التطبيق
abstract class AppException implements Exception {
  final String message;
  const AppException(this.message);

  @override
  String toString() => 'AppException: $message';
}

// ----------------------------------------------------------------------
// 1. استثناءات الاتصال بالشبكة والخادم (Server/Network Exceptions)
// ----------------------------------------------------------------------

// فئة للأخطاء العامة المتعلقة بالخادم (مثل 500 Internal Server Error)
class ServerException extends AppException {
  const ServerException(String message) : super(message);
}

// خطأ عدم صلاحية الدخول (مثل 401 Unauthorized أو 403 Forbidden)
// يتم رميه عند انتهاء صلاحية التوكن أو فشل تسجيل الدخول
class UnauthorizedException extends ServerException {
  const UnauthorizedException(String message) : super(message);
}

// خطأ عدم العثور على المورد (مثل 404 Not Found)
class NotFoundException extends ServerException {
  const NotFoundException(String message) : super(message);
}

// خطأ خاص بعدم الاتصال بالإنترنت أو انتهاء مهلة الاتصال
class NoConnectionException extends AppException {
  const NoConnectionException(String message) : super(message);
}

// ----------------------------------------------------------------------
// 2. استثناءات البيانات المحلية (Local Data Exceptions)
// ----------------------------------------------------------------------

// خطأ متعلق بحفظ البيانات المحلية (مثل فشل حفظ التوكن في SharedPreferences)
class CacheException extends AppException {
  const CacheException(String message) : super(message);
}

// ----------------------------------------------------------------------
// 3. استثناءات أخرى (Other Exceptions)
// ----------------------------------------------------------------------

// خطأ متعلق بالتحقق من صحة الإدخالات (مثلاً: كلمة مرور غير مطابقة)
class ValidationException extends AppException {
  const ValidationException(String message) : super(message);
}
