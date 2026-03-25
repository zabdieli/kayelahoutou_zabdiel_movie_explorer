import 'dart:convert';

import 'package:kayelahoutou_zabdiel_movie_explorer/models/movie.dart';
import 'package:http/http.dart' as http;

class ApiService {
  static const String apiKey = "f1edd765b480af413c13bec41abc261f";
  static const String baseUrl = "https://api.themoviedb.org/3";

  Future<List<Movie>> fetchMovies() async {
    final response = await http.get(
      Uri.parse('$baseUrl/movie/popular?api_key=$apiKey'),
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      List results = data['results'];

      return results.map((json) => Movie.fromJson(json)).toList();
    } else {
      throw Exception('Erreur API');
    }
  }
}
