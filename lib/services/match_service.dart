import '../models/match_model.dart';
import 'api_service.dart';

class MatchService {
  static Future<List<MatchModel>> getMatches() async {
    final response = await ApiService.obtenerPartidos();

    return response.map<MatchModel>((partido) {
      return MatchModel(
        local: partido["teams"]["home"]["name"],
        visitante: partido["teams"]["away"]["name"],
        torneo: partido["league"]["name"],
        fecha: partido["fixture"]["date"]
            .toString()
            .substring(0, 10),
        hora: partido["fixture"]["date"]
            .toString()
            .substring(11, 16),
      );
    }).toList();
  }
}