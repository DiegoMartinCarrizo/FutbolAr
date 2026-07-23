import 'screens/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:mi_primera_app/screens/home_screen.dart';

void main() {
  runApp(const FutbolARApp());
}

class FutbolARApp extends StatelessWidget {
  const FutbolARApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FutbolAR',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}

class InicioPage extends StatelessWidget {
  const InicioPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("⚽ FutbolAR"),
        centerTitle: true,
      ),
      body: const Center(
        child: Text(
          "Bienvenido a FutbolAR",
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}