import 'package:flutter/material.dart';
import 'package:pjam_movie_tracker/models/movie.dart';
import 'package:pjam_movie_tracker/ui/widgets/movie_grid.dart';

class SeeAllPage extends StatelessWidget {
  final String title;
  final Future<List<Movie>> future;

  const SeeAllPage({super.key, required this.title, required this.future});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: FutureMovieGrid(future: future),
    );
  }
}
