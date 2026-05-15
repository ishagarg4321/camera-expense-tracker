import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import '../local_db/hive_boxes.dart';
import '../models/expense.dart';
import '../services/api_service.dart';

class ExpenseProvider extends ChangeNotifier {
  final ApiService _api = ApiService();
  late Box<Expense> _box;
  List<Expense> expenses = [];
  bool loading = false;

  Future<void> init() async {
    _box = Hive.box<Expense>(HiveBoxes.expenses);
    expenses = _box.values.toList()..sort((a, b) => b.date.compareTo(a.date));
    notifyListeners();
    await syncUnsynced();
    await refreshFromServer();
  }

  Future<void> addLocalExpense(Expense expense) async {
    await _box.put(expense.localId, expense);
    expenses = _box.values.toList()..sort((a, b) => b.date.compareTo(a.date));
    notifyListeners();
    await syncUnsynced();
  }

  Future<void> syncUnsynced() async {
    for (final e in _box.values.where((x) => !x.synced && x.localImagePath.isNotEmpty)) {
      try {
        final synced = await _api.createExpense(e);
        e.remoteId = synced.remoteId;
        e.imageUrl = synced.imageUrl;
        e.synced = true;
        await e.save();
      } catch (_) {}
    }
    expenses = _box.values.toList()..sort((a, b) => b.date.compareTo(a.date));
    notifyListeners();
  }

  Future<void> refreshFromServer() async {
    try {
      loading = true; notifyListeners();
      final serverExpenses = await _api.fetchExpenses();
      for (final e in serverExpenses) {
        if (!_box.values.any((x) => x.remoteId == e.remoteId)) {
          await _box.put(e.localId, e);
        }
      }
      expenses = _box.values.toList()..sort((a, b) => b.date.compareTo(a.date));
    } catch (_) {
    } finally {
      loading = false; notifyListeners();
    }
  }

  Future<void> deleteExpense(Expense expense) async {
    if (expense.remoteId != null) {
      try { await _api.deleteExpense(expense.remoteId!); } catch (_) {}
    }
    await expense.delete();
    expenses = _box.values.toList()..sort((a, b) => b.date.compareTo(a.date));
    notifyListeners();
  }

  double totalFor(Duration duration) {
    final cutoff = DateTime.now().subtract(duration);
    return expenses.where((e) => e.date.isAfter(cutoff)).fold(0, (sum, e) => sum + e.amount);
  }
}
