import 'package:flutter/material.dart';

class StandingsScreen extends StatelessWidget {
  const StandingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        "🏆 Tabla de posiciones",
        style: TextStyle(fontSize: 28),
      ),
    );
  }
}