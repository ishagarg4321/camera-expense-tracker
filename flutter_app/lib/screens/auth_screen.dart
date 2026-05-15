import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import 'home_screen.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  final name = TextEditingController();
  final email = TextEditingController();
  final password = TextEditingController();
  bool signupMode = false;

  Future<void> submit() async {
    try {
      final auth = context.read<AuthProvider>();
      if (signupMode) {
        await auth.signup(name.text.trim(), email.text.trim(), password.text.trim());
      } else {
        await auth.login(email.text.trim(), password.text.trim());
      }
      if (!mounted) return;
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const HomeScreen()));
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Auth failed: $e')));
    }
  }

  @override
  Widget build(BuildContext context) {
    final loading = context.watch<AuthProvider>().loading;
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text('Receipt Expense Tracker', style: Theme.of(context).textTheme.headlineMedium, textAlign: TextAlign.center),
              const SizedBox(height: 28),
              if (signupMode) TextField(controller: name, decoration: const InputDecoration(labelText: 'Name', border: OutlineInputBorder())),
              if (signupMode) const SizedBox(height: 12),
              TextField(controller: email, decoration: const InputDecoration(labelText: 'Email', border: OutlineInputBorder())),
              const SizedBox(height: 12),
              TextField(controller: password, obscureText: true, decoration: const InputDecoration(labelText: 'Password', border: OutlineInputBorder())),
              const SizedBox(height: 18),
              FilledButton(onPressed: loading ? null : submit, child: Text(loading ? 'Please wait...' : signupMode ? 'Create Account' : 'Login')),
              TextButton(onPressed: () => setState(() => signupMode = !signupMode), child: Text(signupMode ? 'Already have an account? Login' : 'New user? Sign up')),
            ],
          ),
        ),
      ),
    );
  }
}
