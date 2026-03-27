import 'package:flutter/material.dart';
import 'package:kayelahoutou_zabdiel_movie_explorer/constants/url_constants.dart';
import '../models/movie.dart';

class MovieDetailScreen extends StatelessWidget {
  final Movie movie;

  const MovieDetailScreen({required this.movie});

  @override
  Widget build(BuildContext context) {
    final imageUrl = "${UrlConstants.baseUrlPost}${movie.posterPath}";

    return Scaffold(
      appBar: AppBar(title: Text(movie.title)),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Image.network(imageUrl),
            Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    movie.title,
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 10),
                  Row(
                    children: [
                      Text(
                        "Score : ",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Text(
                        "${movie.voteAverage}",
                        style: TextStyle(color: Colors.red),
                      ),
                    ],
                  ),
                  SizedBox(height: 10),
                  Row(
                    children: [
                      Text(
                        "Sortie : ",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Text(movie.releaseDate),
                    ],
                  ),
                  SizedBox(height: 10),
                  Text(
                    movie.overview,
                    style: TextStyle(fontStyle: FontStyle.italic),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
