import 'package:flutter/material.dart';

import '../models/match_model.dart';
import '../services/match_service.dart';

import 'live_screen.dart';
import 'fixture_screen.dart';
import 'standings_screen.dart';
import 'settings_screen.dart';
import '../services/api_service.dart';
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _paginaActual = 0;

  Widget _inicio() {
    return FutureBuilder<List<MatchModel>>(
      future: MatchService.getMatches(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }

        if (snapshot.hasError) {
          return Center(
            child: Text("Error: ${snapshot.error}"),
          );
        }

        final partidos = snapshot.data ?? [];

        if (partidos.isEmpty) {
          return const Center(
            child: Text("No hay partidos disponibles"),
          );
        }

        return ListView.builder(
          itemCount: partidos.length,
          itemBuilder: (context, index) {
            final partido = partidos[index];

            return Card(
              margin: const EdgeInsets.all(10),
              child: ListTile(
                leading: const Icon(Icons.sports_soccer),
                title: Text("${partido.local} vs ${partido.visitante}"),
                subtitle: Text(
                  "${partido.torneo}\n${partido.fecha} - ${partido.hora}",
                ),
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final paginas = [
      _inicio(),
      const LiveScreen(),
      const FixtureScreen(),
      const StandingsScreen(),
      const SettingsScreen(),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("⚽ FutbolAR"),
        centerTitle: true,
      ),
      body: paginas[_paginaActual],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _paginaActual,
        onTap: (index) {
          setState(() {
            _paginaActual = index;
          });
        },
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Inicio",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.sports_soccer),
            label: "En vivo",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.calendar_month),
            label: "Fixture",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.emoji_events),
            label: "Tabla",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: "Ajustes",
          ),
        ],
      ),
    );
  }
}