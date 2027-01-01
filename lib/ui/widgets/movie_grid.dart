import 'package:flutter/material.dart';
import 'package:pjam_movie_tracker/models/movie.dart';
import 'package:pjam_movie_tracker/ui/widgets/poster_card.dart';

class MovieGrid extends StatelessWidget {
  final List<Movie> movies;
  final String emptyText;
  final int? Function(int id)? ratingOf;

  const MovieGrid({
    super.key,
    required this.movies,
    required this.emptyText,
    this.ratingOf,
  });

  @override
  Widget build(BuildContext context) {
    if (movies.isEmpty) {
      return Center(child: Text(emptyText));
    }
    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: 140,
        childAspectRatio: 0.55,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
      ),
      itemCount: movies.length,
      itemBuilder: (context, i) =>
          PosterCard(movie: movies[i], rating: ratingOf?.call(movies[i].id)),
    );
  }
}
