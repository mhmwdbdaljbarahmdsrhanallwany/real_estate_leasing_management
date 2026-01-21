import 'dart:convert';

import 'package:http/http.dart' as http;

// function
class ApiService {
  Future<Map<String, dynamic>> postRequest(
    String url,
    Map<String, dynamic> data,
  ) async {
    try {
      final response = await http.post(Uri.parse(url), body: jsonEncode(data));

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        return {"status": "error", "message": "خطأ من السيرفر"};
      }
    } catch (e) {
      return {"status": "error", "message": "حدث خطأ", "error": e.toString()};
    }
  }

  Future<Map<String, dynamic>> getRequest(String url) async {
    try {
      final response = await http.get(Uri.parse(url));
      return jsonDecode(response.body);
    } catch (e) {
      return {
        "status": "error",
        "message": "فشل جلب البيانات",
        "error": e.toString(),
      };
    }
  }
}
