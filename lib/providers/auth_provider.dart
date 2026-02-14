import 'package:flutter/material.dart';

class AuthProvider with ChangeNotifier {
  bool _isAuthenticated = false;
  String? _token;

  bool get isAuthenticated => _isAuthenticated;
  String? get token => _token;

  Future<void> login(String email, String password) async {
    // Implement API call to backend
    // For now, simulate success
    await Future.delayed(const Duration(seconds: 1));
    _isAuthenticated = true;
    _token = 'dummy_token';
    notifyListeners();
  }

  void logout() {
    _isAuthenticated = false;
    _token = null;
    notifyListeners();
  }
}
