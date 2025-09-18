import 'dart:async';
import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  // Base URL of your API
  final String _baseUrl = 'https://betaapi.instantmarkets.com/api';

  // Headers for requests (update with actual authorization if needed)
  final Map<String, String> _headers = {
    'accept' : 'application/json;charset=UTF-8',
    'x-api-key' : 'bXmwcgINGQWWNIwKjpjm4OK85Ka36J2ah80ljfa3',
    'Content-Type' : 'application/json'
  };

  // GET Request
  Future<dynamic> get(String endpoint) async {
    final url = Uri.parse('$_baseUrl/$endpoint');
    try {
      final response = await http.get(url, headers: _headers);
      return _handleResponse(response);
    }catch (e) {
      rethrow;
    }
  }

  // POST Request
  Future<dynamic> post(String endpoint, Map<String, dynamic> data) async {
    final url = Uri.parse('$_baseUrl/$endpoint');
    try {
      final response = await http.post(url, headers: _headers, body: jsonEncode(data));
      return _handleResponse(response);
    } catch (e) {
      rethrow;
    }
  }

  // PUT Request
  Future<dynamic> put(String endpoint, Map<String, dynamic> data) async {
    final url = Uri.parse('$_baseUrl/$endpoint');
    try {
      final response = await http.put(url, headers: _headers, body: jsonEncode(data));
      return _handleResponse(response);
    } catch (e) {
      rethrow;
    }
  }

  // Handle response and errors
  dynamic _handleResponse(http.Response response) {
    switch (response.statusCode) {
      case 200:
      case 201:
        return jsonDecode(response.body);
      case 400:
        throw Exception('Bad request: ${response.body}');
      case 401:
        throw Exception('Unauthorized: ${response.body}');
      case 404:
        throw Exception('Not found: ${response.body}');
      case 500:
      default:
        throw Exception('Server error: ${response.statusCode}');
    }
  }
}
