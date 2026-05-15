import 'dart:io';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/expense.dart';

class ApiService {
  // Android emulator: http://10.0.2.2:5000. Physical device: use your laptop IP.
  static const String baseUrl = 'http://10.0.2.2:5000';
  final Dio _dio = Dio(BaseOptions(baseUrl: baseUrl));

  Future<void> _setAuthHeader() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('token');
    if (token != null) _dio.options.headers['Authorization'] = 'Bearer $token';
  }

  Future<Map<String, dynamic>> signup(String name, String email, String password) async {
    final res = await _dio.post('/auth/signup', data: {'name': name, 'email': email, 'password': password});
    return res.data;
  }

  Future<Map<String, dynamic>> login(String email, String password) async {
    final res = await _dio.post('/auth/login', data: {'email': email, 'password': password});
    return res.data;
  }

  Future<List<Expense>> fetchExpenses() async {
    await _setAuthHeader();
    final res = await _dio.get('/expenses');
    return (res.data as List).map((e) => Expense.fromApi(e)).toList();
  }

  Future<Expense> createExpense(Expense expense) async {
    await _setAuthHeader();
    final formData = FormData.fromMap({
      'amount': expense.amount,
      'category': expense.category,
      'note': expense.note,
      'date': expense.date.toIso8601String(),
      'image': await MultipartFile.fromFile(expense.localImagePath, filename: File(expense.localImagePath).uri.pathSegments.last),
    });
    final res = await _dio.post('/expenses', data: formData);
    return Expense.fromApi(res.data);
  }

  Future<void> deleteExpense(String remoteId) async {
    await _setAuthHeader();
    await _dio.delete('/expenses/$remoteId');
  }
}
