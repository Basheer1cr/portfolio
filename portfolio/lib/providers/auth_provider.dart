import 'package:flutter/foundation.dart';
import '../services/auth_service.dart';

class AuthProvider extends ChangeNotifier {
  final AuthService _service;

  AuthProvider({required AuthService service}) : _service = service;

  String? _email;
  String? get email => _email;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _error;
  String? get error => _error;

  bool get isAuthenticated => _email != null;

  Future<void> checkSession() async {
    _isLoading = true;
    notifyListeners();
    _email = await _service.checkSession();
    _isLoading = false;
    notifyListeners();
  }

  Future<bool> signIn(String email, String password) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    final result = await _service.signIn(email, password);
    _isLoading = false;
    if (result.isSuccess) {
      _email = result.email;
      _error = null;
    } else {
      _error = result.error;
    }
    notifyListeners();
    return result.isSuccess;
  }

  Future<bool> signUp(
      String email, String password, String confirmPassword) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    final result = await _service.signUp(email, password, confirmPassword);
    _isLoading = false;
    if (result.isSuccess) {
      _email = result.email;
      _error = null;
    } else {
      _error = result.error;
    }
    notifyListeners();
    return result.isSuccess;
  }

  Future<void> signOut() async {
    await _service.signOut();
    _email = null;
    _error = null;
    notifyListeners();
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
}
