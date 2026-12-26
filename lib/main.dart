import 'package:flutter/material.dart';
import 'screens/login_screen.dart';

void main() => runApp(const MisanAdminApp());

class MisanAdminApp extends StatelessWidget {
  const MisanAdminApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ديوان محافظة ميسان',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF1A237E)),
        useMaterial3: true,
      ),
      home: const LoginScreen(),
    );
  }
}
