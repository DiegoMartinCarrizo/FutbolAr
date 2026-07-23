import 'live_screen.dart';
import 'fixture_screen.dart';
import 'standings_screen.dart';
import 'settings_screen.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _paginaActual = 0;

  final List<Widget> _paginas = const [
    Center(
      child: Text(
        "🏠 Inicio",
        style: TextStyle(fontSize: 28),
      ),
    ),
    LiveScreen(),
    FixtureScreen(),
    StandingsScreen(),
    SettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("⚽ FutbolAR"),
        centerTitle: true,
      ),
      body: _paginas[_paginaActual],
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
}}