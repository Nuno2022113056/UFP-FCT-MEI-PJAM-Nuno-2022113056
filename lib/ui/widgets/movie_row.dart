import 'package:flutter/material.dart';
import 'package:pjam_movie_tracker/models/movie.dart';
import 'package:pjam_movie_tracker/ui/pages/see_all_page.dart';
import 'package:pjam_movie_tracker/ui/widgets/error_message.dart';
import 'package:pjam_movie_tracker/ui/widgets/poster_card.dart';

/// Fila horizontal de filmes, que pede os seus próprios dados.
class MovieRow extends StatefulWidget {
  final String title;
  final Future<List<Movie>> Function() loadMovies;

  const MovieRow({super.key, required this.title, required this.loadMovies});

  @override
  State<MovieRow> createState() => _MovieRowState();
}

class _MovieRowState extends State<MovieRow> {
  late Future<List<Movie>> _movies;

  void _getMovies() {
    _movies = widget.loadMovies();
  }

  @override
  void initState() {
    super.initState();
    _getMovies();
  }

  void _openSeeAll(List<Movie> movies) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => SeeAllPage(title: widget.title, movies: movies),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Movie>>(
      future: _movies,
      builder: (context, snapshot) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 20, 8, 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    widget.title,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  TextButton(
                    onPressed: snapshot.hasData
                        ? () => _openSeeAll(snapshot.data!)
                        : null,
                    child: const Text('Ver Tudo'),
                  ),
                ],
              ),
            ),
            SizedBox(height: 260, child: _buildMovies(snapshot)),
          ],
        );
      },
    );
  }

  Widget _buildMovies(AsyncSnapshot<List<Movie>> snapshot) {
    if (snapshot.connectionState == ConnectionState.waiting) {
      return const Center(child: CircularProgressIndicator());
    } else if (snapshot.hasError) {
      return ErrorMessage(
        message: '${snapshot.error}',
        onRetry: () => setState(() => _getMovies()),
      );
    }

    final movies = snapshot.data!;
    return ListView.separated(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      itemCount: movies.length,
      separatorBuilder: (context, index) => const SizedBox(width: 12),
      itemBuilder: (context, index) => PosterCard(movie: movies[index]),
    );
  }
}
