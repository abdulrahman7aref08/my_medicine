/// إعدادات بيئة الإنتاج (Production Environment)
/// تستخدم عندما يكون isDebug = false داخل AppConfig

class ProdConfig {
  static const String baseUrl = "https://prod-your-erp-site.com";
  static const String apiKey = "PROD_API_KEY_HERE";
  static const String apiSecret = "PROD_API_SECRET_HERE";
}