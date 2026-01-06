import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/movie.dart';

class ApiService {
  // ✅ YOUR LOCAL IP
  static const String baseUrl = "http://172.20.10.7:8000";

  static Future<List<Movie>> recommendMovie(String movieName) async {
    final url = Uri.parse("$baseUrl/recommend");

    final response = await http.post(
      url,
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({"movie_name": movieName}),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return (data["recommendations"] as List)
          .map((e) => Movie.fromJson(e))
          .toList();
    } else {
      throw Exception("Movie not found");
    }
  }


  static Future<List<String>> autocomplete(String query) async {
    final url = Uri.parse("$baseUrl/autocomplete?q=$query");

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return List<String>.from(data["results"]);
    } else {
      return [];
    }
  }

}
