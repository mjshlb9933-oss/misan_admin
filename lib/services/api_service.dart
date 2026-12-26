import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  // ⚠️ غيّر IP حسب هاتفك — تحقق: ifconfig | grep "inet "
  static const String baseUrl = 'http://192.168.0.101:8080/misan_api';
  
  static Future<Map<String, dynamic>> login(String username, String password) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/auth.php?action=login'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'username': username, 'password': password}),
      );
      return jsonDecode(response.body);
    } catch (e) {
      return {'success': false, 'error': 'فشل الاتصال: $e'};
    }
  }
  
  static Future<Map<String, dynamic>> getDepartments() async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/departments.php?action=list'));
      return jsonDecode(response.body);
    } catch (e) {
      return {'success': false, 'error': 'فشل الاتصال: $e'};
    }
  }
  
  static Future<Map<String, dynamic>> addDepartment(String name, String managerName, String managerEmail, String description) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/departments.php?action=add'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'name': name,
          'manager_name': managerName,
          'manager_email': managerEmail,
          'description': description,
        }),
      );
      return jsonDecode(response.body);
    } catch (e) {
      return {'success': false, 'error': 'فشل الاتصال: $e'};
    }
  }
}
