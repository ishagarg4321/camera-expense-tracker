import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../services/api_service.dart';

class AuthProvider extends ChangeNotifier {
  final ApiService _api = ApiService();
  bool loading = false;
  String? token;

  Future<bool> checkLogin() async {
    final prefs = await SharedPreferences.getInstance();
    token = prefs.getString('token');
    return token != null;
  }

  Future<void> login(String email, String password) async {
    loading = true; notifyListeners();
    final data = await _api.login(email, password);
    token = data['token'];
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('token', token!);
    loading = false; notifyListeners();
  }

  Future<void> signup(String name, String email, String password) async {
    loading = true; notifyListeners();
    final data = await _api.signup(name, email, password);
    token = data['token'];
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('token', token!);
    loading = false; notifyListeners();
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('token');
    token = null;
    notifyListeners();
  }
}
