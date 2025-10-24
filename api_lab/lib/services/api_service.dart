// lib/services/api_service.dart
import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  // GET posts from jsonplaceholder
  Future<List<dynamic>> fetchPosts() async {
    final uri = Uri.parse('https://jsonplaceholder.typicode.com/posts');
    final resp = await http.get(uri);
    if (resp.statusCode == 200) {
      return jsonDecode(resp.body) as List<dynamic>; // list of maps
    } else {
      throw Exception('Failed to load posts (status ${resp.statusCode})');
    }
  }

  // POST to reqres.in (example)
  Future<Map<String, dynamic>> createPost(String title, String body) async {
    final uri = Uri.parse('https://reqres.in/api/posts');
    final resp = await http.post(uri,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'title': title, 'body': body}));
    if (resp.statusCode >= 200 && resp.statusCode < 300) {
      return jsonDecode(resp.body) as Map<String, dynamic>;
    } else {
      throw Exception('Failed to create post (status ${resp.statusCode})');
    }
  }

  // CBU API: fetch currencies (all for today or for a date or single code)
  // baseUrl: https://cbu.uz/ru/arkhiv-kursov-valyut/json/
  Future<List<dynamic>> fetchCbuAll({String? date}) async {
    final base = 'https://cbu.uz/ru/arkhiv-kursov-valyut/json';
    final String url = (date == null || date.isEmpty) ? '$base/' : '$base/all/$date/';
    final uri = Uri.parse(url);
    final resp = await http.get(uri);
    if (resp.statusCode == 200) {
      return jsonDecode(resp.body) as List<dynamic>;
    } else {
      throw Exception('Failed to fetch currency data (status ${resp.statusCode})');
    }
  }

  // Fetch one currency code for a date: returns list of one or empty
  Future<List<dynamic>> fetchCbuByCode(String code, {String? date}) async {
    final base = 'https://cbu.uz/ru/arkhiv-kursov-valyut/json';
    final uri = (date == null || date.isEmpty)
        ? Uri.parse('$base/$code/')
        : Uri.parse('$base/$code/$date/');
    final resp = await http.get(uri);
    if (resp.statusCode == 200) {
      final decoded = jsonDecode(resp.body);
      // API sometimes returns a list even for single code; normalize to list
      if (decoded is List) return decoded as List<dynamic>;
      return [decoded];
    } else {
      throw Exception('Failed to fetch currency (status ${resp.statusCode})');
    }
  }
}
