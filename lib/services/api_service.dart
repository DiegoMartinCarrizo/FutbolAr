import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String apiKey = "0b110dbeb68c2404cb793692a6f677ad";

  static Future<List<dynamic>> obtenerPartidos() async {
    final url = Uri.parse(
      "https://v3.football.api-sports.io/fixtures?league=128&season=2026",
    );

    final response = await http.get(
      url,
      headers: {
        "x-apisports-key": apiKey,
      },
    );

    print("Status: ${response.statusCode}");
    print("Body: ${response.body}");

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return data["response"];
    } else {
      throw Exception("Error ${response.statusCode}");
    }
  }
}