import 'package:flutter/material.dart';

class FixtureScreen extends StatelessWidget {
  const FixtureScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        "📅 Fixture",
        style: TextStyle(fontSize: 28),
      ),
    );
  }
}