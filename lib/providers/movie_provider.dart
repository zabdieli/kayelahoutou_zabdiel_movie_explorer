import 'package:flutter/material.dart';
import 'package:kayelahoutou_zabdiel_movie_explorer/models/movie.dart';

class MovieProvider extends ChangeNotifier {
  List<Movie> _favorites = [];

  List<Movie> get favorites => _favorites;

  void toggleFavorite(Movie movie) {
    if (isFavorite(movie)) {
      _favorites.removeWhere((m) => m.id == movie.id);
    } else {
      _favorites.add(movie);
    }
    notifyListeners();
  }

  bool isFavorite(Movie movie) {
    return _favorites.any((m) => m.id == movie.id);
  }
}
