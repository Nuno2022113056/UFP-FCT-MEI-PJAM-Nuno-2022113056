import 'package:flutter/material.dart';
import 'package:pjam_movie_tracker/models/movie.dart';
import 'package:pjam_movie_tracker/ui/app_theme.dart';

class MovieDetailPage extends StatelessWidget {
  final Movie movie;

  const MovieDetailPage({super.key, required this.movie});

  void _showSoon(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: Text(movie.title)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: SizedBox(
                    width: 140,
                    child: AspectRatio(
                      aspectRatio: 2 / 3,
                      child: movie.posterUrl == null
                          ? Container(
                              color: AppTheme.card,
                              child: const Icon(Icons.movie),
                            )
                          : Image.network(movie.posterUrl!, fit: BoxFit.cover),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(movie.title, style: textTheme.titleLarge),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          const Icon(Icons.star,
                              color: AppTheme.accent, size: 20),
                          const SizedBox(width: 4),
                          Text(movie.voteAverage.toStringAsFixed(1)),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        movie.releaseDate.isEmpty
                            ? 'Data de estreia desconhecida'
                            : 'Estreia: ${movie.releaseDate}',
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            Text('Sinopse', style: textTheme.titleMedium),
            const SizedBox(height: 8),
            Text(
              movie.overview.isEmpty
                  ? 'Sem sinopse disponível.'
                  : movie.overview,
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: () =>
                    _showSoon(context, "Em breve: guardar em 'Vistos'"),
                icon: const Icon(Icons.check),
                label: const Text('Marcar como visto'),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () =>
                    _showSoon(context, "Em breve: guardar em 'Planeio ver'"),
                icon: const Icon(Icons.bookmark_add_outlined),
                label: const Text('Planeio ver'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}