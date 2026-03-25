import 'package:flutter/material.dart';
import 'package:kayelahoutou_zabdiel_movie_explorer/providers/movie_provider.dart';
import 'package:provider/provider.dart';
import '../models/movie.dart';

class MovieCard extends StatelessWidget {
  final Movie movie;
  final VoidCallback onTap;

  const MovieCard({super.key, required this.movie, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final imageUrl = "https://image.tmdb.org/t/p/w500${movie.posterPath}";

    return Card(
      margin: EdgeInsets.all(8),
      child: ListTile(
        leading: Image.network(imageUrl, width: 50 /*fit: BoxFit.cover*/),
        title: Text(movie.title),
        subtitle: Text("${movie.voteAverage}"),
        onTap: onTap,
        trailing: Consumer<MovieProvider>(
          builder: (context, provider, child) {
            final isFav = provider.isFavorite(movie);

            return IconButton(
              icon: Icon(
                isFav ? Icons.favorite : Icons.favorite_border,
                color: Colors.red,
              ),
              onPressed: () {
                provider.toggleFavorite(movie);
              },
            );
          },
        ),
      ),
    );
  }
}
