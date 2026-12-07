import 'package:flutter/material.dart';
import 'database/app_database.dart';
import 'screens/login_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await AppDatabase.instance.database;
  runApp(const SrAutoApp());
}

class SrAutoApp extends StatelessWidget {
  const SrAutoApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'S&R Auto',
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF1769AA)),
      scaffoldBackgroundColor: const Color(0xFFF4F6F8),
      appBarTheme: const AppBarTheme(backgroundColor: Color(0xFF101820), foregroundColor: Colors.white),
      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        filled: true, fillColor: Colors.white,
      ),
    ),
    home: const LoginScreen(),
  );
}
