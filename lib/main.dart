import 'package:flutter/material.dart';
import 'screens/home_page.dart';

void main() => runApp(const DawwirApp());

class DawwirApp extends StatelessWidget {
  const DawwirApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Dawwir',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: const Color(0xFF14A38B),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}