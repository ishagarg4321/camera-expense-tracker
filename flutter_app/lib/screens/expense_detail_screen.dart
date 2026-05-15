import 'dart:io';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:photo_view/photo_view.dart';
import 'package:provider/provider.dart';
import '../models/expense.dart';
import '../providers/expense_provider.dart';

class ExpenseDetailScreen extends StatelessWidget {
  final Expense expense;
  const ExpenseDetailScreen({super.key, required this.expense});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Expense Detail')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          SizedBox(
            height: 360,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: PhotoView(
                imageProvider: expense.imageUrl != null
                    ? CachedNetworkImageProvider(expense.imageUrl!)
                    : FileImage(File(expense.localImagePath)) as ImageProvider,
              ),
            ),
          ),
          const SizedBox(height: 18),
          Text('₹${expense.amount.toStringAsFixed(2)}', style: Theme.of(context).textTheme.headlineMedium),
          Text('Category: ${expense.category}'),
          Text('Date: ${DateFormat.yMMMd().format(expense.date)}'),
          if (expense.note.isNotEmpty) Text('Note: ${expense.note}'),
          Text(expense.synced ? 'Synced' : 'Pending sync'),
          const SizedBox(height: 20),
          OutlinedButton.icon(
            icon: const Icon(Icons.delete),
            label: const Text('Delete Expense'),
            onPressed: () async {
              final yes = await showDialog<bool>(
                context: context,
                builder: (_) => AlertDialog(
                  title: const Text('Delete expense?'),
                  content: const Text('This action cannot be undone.'),
                  actions: [
                    TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Cancel')),
                    FilledButton(onPressed: () => Navigator.pop(context, true), child: const Text('Delete')),
                  ],
                ),
              );
              if (yes == true && context.mounted) {
                await context.read<ExpenseProvider>().deleteExpense(expense);
                if (context.mounted) Navigator.pop(context);
              }
            },
          )
        ],
      ),
    );
  }
}
