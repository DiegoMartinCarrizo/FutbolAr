import 'package:flutter/material.dart';
import '../models/match_model.dart';

class MatchCard extends StatelessWidget {
  final MatchModel partido;

  const MatchCard({
    super.key,
    required this.partido,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      margin: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 6,
      ),
      child: ListTile(
        leading: const Icon(
          Icons.sports_soccer,
          color: Colors.green,
        ),
        title: Text(
          "${partido.local} vs ${partido.visitante}",
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Text(
          "${partido.torneo}\n${partido.fecha} - ${partido.hora}",
        ),
      ),
    );
  }
}