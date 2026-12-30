import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:pjam_movie_tracker/models/movie.dart';
import 'package:pjam_movie_tracker/state/library_store.dart';
import 'package:pjam_movie_tracker/state/profile_store.dart';
import 'package:pjam_movie_tracker/ui/widgets/poster_card.dart';

class ListsPage extends StatelessWidget {
  const ListsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final store = context.watch<LibraryStore>();
    final showRatings = context.watch<ProfileStore>().showRatings;

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('As minhas listas'),
          bottom: TabBar(
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white70,
            indicatorColor: Colors.white,
            tabs: [
              Tab(text: 'Vistos (${store.watched.length})'),
              Tab(text: 'Planeio ver (${store.planned.length})'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _MovieGrid(
              movies: store.watched,
              emptyText: 'Ainda não marcaste filmes como vistos',
              ratingOf: showRatings ? store.ratingOf : null,
            ),
            _MovieGrid(
              movies: store.planned,
              emptyText: 'Ainda não planeaste ver nenhum filme',
            ),
          ],
        ),
      ),
    );
  }
}

class _MovieGrid extends StatelessWidget {
  final List<Movie> movies;
  final String emptyText;
  final int? Function(int id)? ratingOf;

  const _MovieGrid({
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
