import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../providers/expense_provider.dart';
import 'auth_screen.dart';
import 'expense_form_screen.dart';
import 'expense_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final picker = ImagePicker();
  String search = '';

  @override
  void initState() {
    super.initState();
    Future.microtask(() => context.read<ExpenseProvider>().init());
  }

  Future<void> pickImage(ImageSource source) async {
    final image = await picker.pickImage(source: source, imageQuality: 75);
    if (image == null || !mounted) return;
    Navigator.push(context, MaterialPageRoute(builder: (_) => ExpenseFormScreen(imagePath: image.path)));
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ExpenseProvider>();
    final expenses = provider.expenses.where((e) => e.category.toLowerCase().contains(search.toLowerCase()) || e.note.toLowerCase().contains(search.toLowerCase())).toList();
    return Scaffold(
      appBar: AppBar(
        title: const Text('Camera Expenses'),
        actions: [
          IconButton(onPressed: provider.refreshFromServer, icon: const Icon(Icons.sync)),
          IconButton(onPressed: () async { await context.read<AuthProvider>().logout(); if (!mounted) return; Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const AuthScreen())); }, icon: const Icon(Icons.logout)),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(children: [
              Expanded(child: _summaryCard('Today', provider.totalFor(const Duration(days: 1)))),
              const SizedBox(width: 8),
              Expanded(child: _summaryCard('Week', provider.totalFor(const Duration(days: 7)))),
              const SizedBox(width: 8),
              Expanded(child: _summaryCard('Month', provider.totalFor(const Duration(days: 30)))),
            ]),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: TextField(
              onChanged: (v) => setState(() => search = v),
              decoration: const InputDecoration(prefixIcon: Icon(Icons.search), hintText: 'Search by category or note', border: OutlineInputBorder()),
            ),
          ),
          Expanded(
            child: expenses.isEmpty
                ? const Center(child: Text('No expenses yet. Tap camera to add one.'))
                : ListView.builder(
                    itemCount: expenses.length,
                    itemBuilder: (_, i) {
                      final e = expenses[i];
                      return ListTile(
                        leading: CircleAvatar(child: Text(e.category[0])),
                        title: Text('₹${e.amount.toStringAsFixed(2)} • ${e.category}'),
                        subtitle: Text('${DateFormat.yMMMd().format(e.date)} ${e.synced ? '' : '• pending sync'}'),
                        trailing: const Icon(Icons.chevron_right),
                        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => ExpenseDetailScreen(expense: e))),
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => showModalBottomSheet(context: context, builder: (_) => SafeArea(child: Wrap(children: [
          ListTile(leading: const Icon(Icons.camera_alt), title: const Text('Capture receipt'), onTap: () { Navigator.pop(context); pickImage(ImageSource.camera); }),
          ListTile(leading: const Icon(Icons.photo), title: const Text('Pick from gallery'), onTap: () { Navigator.pop(context); pickImage(ImageSource.gallery); }),
        ]))),
        icon: const Icon(Icons.camera_alt),
        label: const Text('Add Receipt'),
      ),
    );
  }

  Widget _summaryCard(String label, double amount) => Card(child: Padding(padding: const EdgeInsets.all(10), child: Column(children: [Text(label), Text('₹${amount.toStringAsFixed(0)}', style: const TextStyle(fontWeight: FontWeight.bold))])));
}
