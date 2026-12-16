import 'package:flutter/material.dart';
import 'package:pjam_movie_tracker/models/movie.dart';
import 'package:pjam_movie_tracker/services/tmdb_service.dart';
import 'package:pjam_movie_tracker/ui/widgets/movie_row.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TmdbService _service = TmdbService();
  late final Future<List<Movie>> _trending;
  late final Future<List<Movie>> _nowPlaying;

  @override
  void initState() {
    super.initState();
    _trending = _service.getTrending();
    _nowPlaying = _service.getNowPlaying();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: ListView(
        children: [
          MovieRow(title: 'Destaques', future: _trending),
          MovieRow(title: 'Novidades', future: _nowPlaying),
        ],
      ),
    );
  }
}
