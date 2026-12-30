import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:pjam_movie_tracker/models/movie.dart';
import 'package:pjam_movie_tracker/services/tmdb_service.dart';
import 'package:pjam_movie_tracker/state/profile_store.dart';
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
    final profile = context.watch<ProfileStore>();

    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: ListView(
        children: [
          if (profile.showTrending)
            MovieRow(title: 'Destaques', future: _trending),
          if (profile.showNowPlaying)
            MovieRow(title: 'Novidades', future: _nowPlaying),
          if (!profile.showTrending && !profile.showNowPlaying)
            const Padding(
              padding: EdgeInsets.all(32),
              child: Text(
                'Escolheste não mostrar filmes na Home',
                textAlign: TextAlign.center,
              ),
            ),
        ],
      ),
    );
  }
}
