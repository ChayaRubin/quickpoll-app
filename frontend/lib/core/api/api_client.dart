import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiException implements Exception {
  final String message;
  final int? statusCode;

  ApiException(this.message, [this.statusCode]);

  @override
  String toString() => message;
}

class ApiClient {
  ApiClient({required this.baseUrl});

  final String baseUrl;
  String? _authToken;

  void setAuthToken(String? token) {
    _authToken = token;
  }

  String _url(String path) {
    final base = baseUrl.endsWith('/') ? baseUrl.substring(0, baseUrl.length - 1) : baseUrl;
    final p = path.startsWith('/') ? path : '/$path';
    return '$base$p';
  }

  Map<String, String> _headers({bool json = false}) {
    final headers = <String, String>{};
    if (json) {
      headers['Content-Type'] = 'application/json';
    }
    final token = _authToken;
    if (token != null && token.isNotEmpty) {
      headers['Authorization'] = 'Bearer $token';
    }
    return headers;
  }

  Future<Map<String, dynamic>> get(String path) async {
    try {
      final res = await http.get(
        Uri.parse(_url(path)),
        headers: _headers(),
      );
      return _handleResponse(res);
    } catch (e) {
      if (e is ApiException) rethrow;
      throw ApiException('Network error: ${e.toString()}');
    }
  }

  Future<Map<String, dynamic>> post(String path, [Map<String, dynamic>? body]) async {
    try {
      final res = await http.post(
        Uri.parse(_url(path)),
        headers: _headers(json: true),
        body: body != null ? jsonEncode(body) : null,
      );
      return _handleResponse(res);
    } catch (e) {
      if (e is ApiException) rethrow;
      throw ApiException('Network error: ${e.toString()}');
    }
  }

  Future<void> delete(String path) async {
    try {
      final res = await http.delete(
        Uri.parse(_url(path)),
        headers: _headers(),
      );
      if (res.statusCode == 204 || res.statusCode == 200) return;
      _handleResponse(res);
    } catch (e) {
      if (e is ApiException) rethrow;
      throw ApiException('Network error: ${e.toString()}');
    }
  }

  Map<String, dynamic> _handleResponse(http.Response res) {
    final body = res.body.isNotEmpty
        ? (jsonDecode(res.body) as Map<String, dynamic>? ?? <String, dynamic>{})
        : <String, dynamic>{};

    if (res.statusCode >= 200 && res.statusCode < 300) {
      return body;
    }

    final message = body['error'] as String? ?? 'Request failed (${res.statusCode})';
    throw ApiException(message, res.statusCode);
  }
}
