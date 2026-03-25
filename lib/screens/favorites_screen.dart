import 'package:flutter/material.dart';
import 'package:kayelahoutou_zabdiel_movie_explorer/providers/movie_provider.dart';
import 'package:kayelahoutou_zabdiel_movie_explorer/screens/movie_detail_screen.dart';
import 'package:kayelahoutou_zabdiel_movie_explorer/widgets/movie_card.dart';
import 'package:provider/provider.dart';

class FavoritesScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final movieProvider = Provider.of<MovieProvider>(context);
    final favorites = movieProvider.favorites;

    return Scaffold(
      appBar: AppBar(title: Text('Favorites')),
      body: favorites.isEmpty
          ? Center(child: Text("Aucun film en favoris"))
          : ListView.builder(
              itemCount: favorites.length,
              itemBuilder: (context, index) {
                final movie = favorites[index];

                return MovieCard(
                  movie: movie,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => MovieDetailScreen(movie: movie),
                      ),
                    );
                  },
                );
              },
            ),
    );
  }
}
