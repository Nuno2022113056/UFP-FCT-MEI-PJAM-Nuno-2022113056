import 'package:flutter/material.dart';
import 'package:pjam_movie_tracker/models/movie.dart';
import 'package:pjam_movie_tracker/ui/widgets/movie_grid.dart';

class SeeAllPage extends StatelessWidget {
  final String title;
  final List<Movie> movies;

  const SeeAllPage({super.key, required this.title, required this.movies});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: MovieGrid(movies: movies, emptyText: 'Sem filmes'),
    );
  }
}
