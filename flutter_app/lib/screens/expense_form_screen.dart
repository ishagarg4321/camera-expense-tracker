import 'dart:io';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/expense.dart';
import '../providers/expense_provider.dart';

class ExpenseFormScreen extends StatefulWidget {
  final String imagePath;
  const ExpenseFormScreen({super.key, required this.imagePath});

  @override
  State<ExpenseFormScreen> createState() => _ExpenseFormScreenState();
}

class _ExpenseFormScreenState extends State<ExpenseFormScreen> {
  final amount = TextEditingController();
  final note = TextEditingController();
  String category = 'Food';
  DateTime date = DateTime.now();
  final categories = ['Food', 'Travel', 'Utilities', 'Shopping', 'Health', 'Other'];

  Future<void> save() async {
    final parsed = double.tryParse(amount.text.trim());
    if (parsed == null || parsed <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Enter valid amount')));
      return;
    }
    final expense = Expense(
      localId: DateTime.now().millisecondsSinceEpoch.toString(),
      amount: parsed,
      category: category,
      note: note.text.trim(),
      date: date,
      localImagePath: widget.imagePath,
    );
    await context.read<ExpenseProvider>().addLocalExpense(expense);
    if (!mounted) return;
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Expense')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ClipRRect(borderRadius: BorderRadius.circular(16), child: Image.file(File(widget.imagePath), height: 260, fit: BoxFit.cover)),
          const SizedBox(height: 16),
          TextField(controller: amount, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Amount', prefixText: '₹ ', border: OutlineInputBorder())),
          const SizedBox(height: 12),
          DropdownButtonFormField(value: category, items: categories.map((c) => DropdownMenuItem(value: c, child: Text(c))).toList(), onChanged: (v) => setState(() => category = v!), decoration: const InputDecoration(labelText: 'Category', border: OutlineInputBorder())),
          const SizedBox(height: 12),
          TextField(controller: note, decoration: const InputDecoration(labelText: 'Note optional', border: OutlineInputBorder())),
          const SizedBox(height: 12),
          ListTile(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8), side: BorderSide(color: Theme.of(context).dividerColor)),
            title: Text('Date: ${date.day}/${date.month}/${date.year}'),
            trailing: const Icon(Icons.calendar_month),
            onTap: () async {
              final picked = await showDatePicker(context: context, firstDate: DateTime(2020), lastDate: DateTime(2100), initialDate: date);
              if (picked != null) setState(() => date = picked);
            },
          ),
          const SizedBox(height: 18),
          FilledButton.icon(onPressed: save, icon: const Icon(Icons.save), label: const Text('Save Expense')),
        ],
      ),
    );
  }
}
