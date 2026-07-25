import '../models/match_model.dart';
import '../services/api_service.dart';

class MatchRepository {
  Future<List<MatchModel>> getMatches() async {
    final response = await ApiService.obtenerPartidos();

    return response.map<MatchModel>((match) {
      return MatchModel(
        local: match["teams"]["home"]["name"],
        visitante: match["teams"]["away"]["name"],
        torneo: match["league"]["name"],
        fecha: match["fixture"]["date"].toString().substring(0, 10),
        hora: match["fixture"]["date"].toString().substring(11, 16),
      );
    }).toList();
  }
}