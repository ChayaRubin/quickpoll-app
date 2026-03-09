import 'package:flutter/foundation.dart';
import '../core/api/api_client.dart';
import '../core/api/endpoints.dart';

class AuthProvider with ChangeNotifier {
  AuthProvider({required ApiClient apiClient}) : _client = apiClient;

  ApiClient _client;

  String? _token;
  String? _email;
  String? _error;
  bool _loading = false;

  bool get isAuthenticated => _token != null;
  String? get email => _email;
  String? get error => _error;
  bool get loading => _loading;

  void updateClient(ApiClient client) {
    _client = client;
    if (_token != null) {
      _client.setAuthToken(_token);
    }
  }

  Future<bool> register(String email, String password) async {
    _loading = true;
    _error = null;
    notifyListeners();
    try {
      final res = await _client.post(Endpoints.register, {
        'email': email,
        'password': password,
      });
      _token = res['token'] as String?;
      final user = res['user'] as Map<String, dynamic>?;
      _email = user?['email'] as String?;
      _client.setAuthToken(_token);
      _error = null;
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return false;
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  Future<bool> login(String email, String password) async {
    _loading = true;
    _error = null;
    notifyListeners();
    try {
      final res = await _client.post(Endpoints.login, {
        'email': email,
        'password': password,
      });
      _token = res['token'] as String?;
      final user = res['user'] as Map<String, dynamic>?;
      _email = user?['email'] as String?;
      _client.setAuthToken(_token);
      _error = null;
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return false;
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  void logout() {
    _token = null;
    _email = null;
    _client.setAuthToken(null);
    notifyListeners();
  }
}

