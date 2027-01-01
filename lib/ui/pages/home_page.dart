import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:pjam_movie_tracker/services/tmdb_service.dart';
import 'package:pjam_movie_tracker/state/profile_store.dart';
import 'package:pjam_movie_tracker/ui/widgets/movie_row.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final service = TmdbService();

    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: Consumer<ProfileStore>(
        builder: (context, profile, child) {
          if (!profile.showTrending && !profile.showNowPlaying) {
            return const Center(
              child: Text('Escolheste não mostrar filmes na Home'),
            );
          }
          return SingleChildScrollView(
            child: Column(
              children: [
                if (profile.showTrending)
                  MovieRow(title: 'Destaques', loadMovies: service.getTrending),
                if (profile.showNowPlaying)
                  MovieRow(
                    title: 'Novidades',
                    loadMovies: service.getNowPlaying,
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}
