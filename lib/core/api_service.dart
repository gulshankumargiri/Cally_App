import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  Future<dynamic> post(String url, Map<String, dynamic> body) async {
    final res = await http.post(
      Uri.parse(url),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(body),
    );
    if (res.statusCode >= 200 && res.statusCode < 300) return jsonDecode(res.body);
    throw Exception("POST failed: ${res.body}");
  }

  Future<dynamic> get(String url) async {
    final res = await http.get(Uri.parse(url));
    if (res.statusCode >= 200 && res.statusCode < 300) return jsonDecode(res.body);
    throw Exception("GET failed: ${res.body}");
  }
}
