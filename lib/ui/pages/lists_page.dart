import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:pjam_movie_tracker/state/library_store.dart';
import 'package:pjam_movie_tracker/state/profile_store.dart';
import 'package:pjam_movie_tracker/ui/widgets/movie_grid.dart';

class ListsPage extends StatelessWidget {
  const ListsPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Só se lê o valor uma vez, por isso não é preciso ouvir alterações.
    final showRatings = Provider.of<ProfileStore>(
      context,
      listen: false,
    ).showRatings;

    return Consumer<LibraryStore>(
      builder: (context, store, child) {
        final watched = store.watched;
        final planned = store.planned;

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
                  Tab(text: 'Vistos (${watched.length})'),
                  Tab(text: 'Planeio ver (${planned.length})'),
                ],
              ),
            ),
            body: TabBarView(
              children: [
                MovieGrid(
                  movies: watched,
                  emptyText: 'Ainda não marcaste filmes como vistos',
                  showRatings: showRatings,
                ),
                MovieGrid(
                  movies: planned,
                  emptyText: 'Ainda não planeaste ver nenhum filme',
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
