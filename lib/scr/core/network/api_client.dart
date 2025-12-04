import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../config/app_config.dart';

class ApiClient {
  final http.Client client = http.Client();

  Map<String, String> get headers => {
    "Content-Type": "application/json",
    "Accept": "application/json",
    "Authorization": "token ${AppConfig.apiKey}:${AppConfig.apiSecret}",
  };

  Future<dynamic> get(String endpoint) async {
    final url = Uri.parse("${AppConfig.baseUrl}$endpoint");
    final response = await client.get(url, headers: headers);
    return _handleResponse(response);
  }

  Future<dynamic> post(String endpoint, Map<String, dynamic> body) async {
    final url = Uri.parse("${AppConfig.baseUrl}$endpoint");
    final response = await client.post(
      url,
      headers: headers,
      body: json.encode(body),
    );
    return _handleResponse(response);
  }

  dynamic _handleResponse(http.Response response) {
    if (response.statusCode >= 200 && response.statusCode < 300) {
      return json.decode(response.body);
    } else {
      throw Exception("Server Error: ${response.body}");
    }
  }
}