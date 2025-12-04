// lib/src/core/constants/api_endpoints.dart

class ApiEndpoints {
  static const String baseUrl = "http://your-erpnext-server.com";
  // ERPNext Auth Endpoints:
  static const String login = "/api/method/frappe.auth.login";
  static const String logout = "/api/method/frappe.auth.logout";
  static const String register = "/api/method/frappe.auth.register";
  // ERPNext Data Endpoints:
  static const String getProducts = "/api/resource/Item";
// ...
}
