import 'package:flutter/material.dart';

class AuthProvider extends ChangeNotifier {
  bool _isLoggedIn = false;
  bool _isLoading = false;

  bool get isLoggedIn => _isLoggedIn;
  bool get isLoading => _isLoading;

  Future<bool> login(String email, String password) async {
    _isLoading = true;
    notifyListeners();

    // Simulasi delay jaringan selama 1.5 detik
    await Future.delayed(const Duration(milliseconds: 1500));

    // Validasi sederhana: dalam dunia nyata, data ini dikirim ke server API.
    // Di sini langsung di anggap berhasil jika melewati validasi form UI.
    if (email.contains('@') && password.length >= 6) {
      _isLoggedIn = true;
      _isLoading = false;
      notifyListeners();
      return true;
    }

    _isLoading = false;
    notifyListeners();
    return false;
  }

  void logout() {
    _isLoggedIn = false;
    notifyListeners();
  }
}
