import 'package:flutter/material.dart';

import '../models/match_model.dart';
import '../repositories/match_repository.dart';

class MatchProvider extends ChangeNotifier {
  final MatchRepository _repository = MatchRepository();

  List<MatchModel> _matches = [];
  bool _loading = false;
  String? _error;

  List<MatchModel> get matches => _matches;
  bool get loading => _loading;
  String? get error => _error;

  Future<void> cargarPartidos() async {
    _loading = true;
    _error = null;
    notifyListeners();

    try {
      _matches = await _repository.getMatches();
    } catch (e) {
      _error = e.toString();
    }

    _loading = false;
    notifyListeners();
  }
}