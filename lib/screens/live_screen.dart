import 'package:flutter/material.dart';

class LiveScreen extends StatelessWidget {
  const LiveScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        "🔴 Partidos en vivo",
        style: TextStyle(fontSize: 28),
      ),
    );
  }
}