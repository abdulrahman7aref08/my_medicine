import 'dev_config.dart';
import 'prod_config.dart';

/// AppConfig
/// --------------------------------
/// هذا الملف مسؤول عن:
/// - اختيار بيئة التطبيق (تطوير / إنتاج)
/// - تحميل إعدادات API الخاصة بـ ERPNext
/// - قراءة baseUrl, apiKey, apiSecret
/// --------------------------------
/// يجب استدعاء AppConfig.init() قبل تشغيل التطبيق
/// داخل ملف main.dart

class AppConfig {
  /// إذا true → يستخدم إعدادات التطوير DevConfig
  /// إذا false → يستخدم إعدادات الإنتاج ProdConfig
  static bool isDebug = true;

  /// يتم تحميلهم أثناء init()
  static late String baseUrl;
  static late String apiKey;
  static late String apiSecret;

  /// استدعِ هذا التابع قبل runApp()
  static Future<void> init() async {
    if (isDebug) {
      // إعدادات التطوير
      baseUrl = DevConfig.baseUrl;
      apiKey = DevConfig.apiKey;
      apiSecret = DevConfig.apiSecret;
    } else {
      // إعدادات الإنتاج
      baseUrl = ProdConfig.baseUrl;
      apiKey = ProdConfig.apiKey;
      apiSecret = ProdConfig.apiSecret;
    }
  }
}