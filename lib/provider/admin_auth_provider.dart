import 'package:flutter/material.dart';

class AdminAuthProvider with ChangeNotifier {
  bool _isLoggedIn = false;

  bool get isLoggedIn => _isLoggedIn;

  // DATA ADMIN HARDCODE
  final String _username = 'admin';
  final String _password = '12345';

  bool login(String username, String password) {
    if (username == _username && password == _password) {
      _isLoggedIn = true;
      notifyListeners();
      return true;
    }
    return false;
  }

  void logout() {
    _isLoggedIn = false;
    notifyListeners();
  }
}
