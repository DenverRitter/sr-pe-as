import 'package:flutter/material.dart';
import '../database/app_database.dart';
import 'home_screen.dart';
import 'register_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final email = TextEditingController(text: 'cliente@srauto.com');
  final password = TextEditingController(text: '123456');
  bool busy = false;
  bool obscure = true;
  String? error;

  Future<void> enter() async {
    setState(() => busy = true);
    final user = await AppDatabase.instance.login(email.text, password.text);
    if (!mounted) return;
    setState(() => busy = false);
    if (user == null) {
      setState(() => error = 'E-mail ou senha inválidos.');
      return;
    }
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => HomeScreen(user: user)),
    );
  }

  @override
  void dispose() {
    email.dispose();
    password.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 440),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Icon(Icons.car_repair, size: 76, color: Color(0xFF1769AA)),
                const Text(
                  'S&R AUTO',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 30, fontWeight: FontWeight.w900),
                ),
                const Text('Peças e Auto Center', textAlign: TextAlign.center),
                const SizedBox(height: 28),
                TextField(
                  controller: email,
                  decoration: const InputDecoration(labelText: 'E-mail'),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: password,
                  obscureText: obscure,
                  decoration: InputDecoration(
                    labelText: 'Senha',
                    suffixIcon: IconButton(
                      onPressed: () => setState(() => obscure = !obscure),
                      icon: Icon(obscure ? Icons.visibility : Icons.visibility_off),
                    ),
                  ),
                ),
                if (error != null)
                  Text(error!, style: const TextStyle(color: Colors.red)),
                const SizedBox(height: 18),
                FilledButton(
                  onPressed: busy ? null : enter,
                  child: Text(busy ? 'Entrando...' : 'Entrar'),
                ),
                TextButton(
                  onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const RegisterScreen()),
                  ),
                  child: const Text('Criar conta de cliente'),
                ),
                const Text(
                  'Cliente: cliente@srauto.com / 123456\nAdmin: admin@srauto.com / 123456',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 12),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
