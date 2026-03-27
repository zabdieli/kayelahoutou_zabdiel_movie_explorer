import 'dart:convert';

import 'package:kayelahoutou_zabdiel_movie_explorer/constants/url_constants.dart';
import 'package:kayelahoutou_zabdiel_movie_explorer/models/movie.dart';
import 'package:http/http.dart' as http;

class ApiService {
  Future<List<Movie>> fetchMovies() async {
    final response = await http.get(
      Uri.parse('${UrlConstants.baseUrl}${UrlConstants.apiKey}'),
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
