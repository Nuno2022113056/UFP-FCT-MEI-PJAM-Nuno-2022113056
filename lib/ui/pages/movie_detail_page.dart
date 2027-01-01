import 'package:flutter/material.dart';
import 'package:pjam_movie_tracker/models/movie.dart';
import 'package:pjam_movie_tracker/models/movie_details.dart';
import 'package:pjam_movie_tracker/services/tmdb_service.dart';
import 'package:pjam_movie_tracker/ui/widgets/cast_card.dart';
import 'package:pjam_movie_tracker/ui/widgets/error_message.dart';
import 'package:provider/provider.dart';
import 'package:pjam_movie_tracker/state/library_store.dart';

class MovieDetailPage extends StatefulWidget {
  final Movie movie;

  const MovieDetailPage({super.key, required this.movie});

  @override
  State<MovieDetailPage> createState() => _MovieDetailPageState();
}

class _MovieDetailPageState extends State<MovieDetailPage> {
  final TmdbService _service = TmdbService();
  late Future<MovieDetails> _details;

  @override
  void initState() {
    super.initState();
    _details = _service.getMovieDetails(widget.movie.id);
  }

  void _retry() {
    setState(() {
      _details = _service.getMovieDetails(widget.movie.id);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.movie.title)),
      body: FutureBuilder<MovieDetails>(
        future: _details,
        builder: (context, snapshot) {
          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildBackdrop(),
                _buildHeader(snapshot.data),
                _buildActions(),
                _buildRating(),
                _buildOverview(),
                _buildCast(snapshot),
                const SizedBox(height: 32),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildBackdrop() {
    final url = widget.movie.backdropUrl;
    if (url == null) return const SizedBox.shrink();

    return SizedBox(
      height: 220,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.network(url, fit: BoxFit.cover),
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.transparent,
                  Theme.of(context).scaffoldBackgroundColor,
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(MovieDetails? details) {
    final movie = widget.movie;
    final textTheme = Theme.of(context).textTheme;
    final info = [
      movie.year,
      details?.formattedRuntime ?? '',
    ].where((text) => text.isNotEmpty).join(' • ');

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Container(
                  width: 110,
                  height: 165,
                  color: Theme.of(context).colorScheme.surfaceContainer,
                  child: movie.posterUrl == null
                      ? const Icon(Icons.movie)
                      : Image.network(movie.posterUrl!, fit: BoxFit.cover),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      movie.title,
                      style: textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      info,
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        const Icon(Icons.star, color: Colors.amber, size: 20),
                        const SizedBox(width: 4),
                        Text(
                          movie.voteAverage == 0
                              ? 'Sem nota'
                              : '${movie.voteAverage.toStringAsFixed(1)} / 10',
                        ),
                      ],
                    ),
                    if (details != null && details.directors.isNotEmpty) ...[
                      const SizedBox(height: 8),
                      Text('Realização: ${details.directors.join(', ')}'),
                    ],
                  ],
                ),
              ),
            ],
          ),
          if (details != null && details.genres.isNotEmpty) ...[
            const SizedBox(height: 16),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final genre in details.genres) Chip(label: Text(genre)),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildActions() {
    final movie = widget.movie;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Consumer<LibraryStore>(
        builder: (context, store, child) {
          final status = store.find(movie.id)?.status;

          return Row(
            children: [
              Expanded(
                child: _buildActionButton(
                  active: status == MovieStatus.watched,
                  icon: Icons.check,
                  label: 'Já vi',
                  onPressed: () => store.toggle(movie, MovieStatus.watched),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildActionButton(
                  active: status == MovieStatus.planned,
                  icon: Icons.bookmark,
                  label: 'Planeio ver',
                  onPressed: () => store.toggle(movie, MovieStatus.planned),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildActionButton({
    required bool active,
    required IconData icon,
    required String label,
    required VoidCallback onPressed,
  }) {
    return active
        ? FilledButton.icon(
            onPressed: onPressed,
            icon: Icon(icon),
            label: Text(label),
          )
        : OutlinedButton.icon(
            onPressed: onPressed,
            icon: Icon(icon),
            label: Text(label),
          );
  }

  Widget _buildRating() {
    final movie = widget.movie;
    return Consumer<LibraryStore>(
      builder: (context, store, child) {
        final saved = store.find(movie.id);
        if (saved?.status != MovieStatus.watched) {
          return const SizedBox.shrink();
        }
        final rating = saved?.rating ?? 0;

        return Padding(
          padding: const EdgeInsets.fromLTRB(16, 24, 16, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                rating == 0 ? 'Dá a tua nota' : 'A tua nota: $rating / 10',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  for (var i = 1; i <= 10; i++)
                    Expanded(
                      child: InkResponse(
                        onTap: () => store.rate(movie, i),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8),
                          child: Icon(
                            i <= rating ? Icons.star : Icons.star_border,
                            color: Colors.amber,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildOverview() {
    final overview = widget.movie.overview;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Sinopse', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          Text(
            overview.isEmpty ? 'Sem sinopse disponível.' : overview,
            style: TextStyle(
              height: 1.5,
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCast(AsyncSnapshot<MovieDetails> snapshot) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 24, 16, 12),
          child: Text('Elenco', style: Theme.of(context).textTheme.titleMedium),
        ),
        SizedBox(height: 190, child: _buildCastContent(snapshot)),
      ],
    );
  }

  Widget _buildCastContent(AsyncSnapshot<MovieDetails> snapshot) {
    if (snapshot.connectionState == ConnectionState.waiting) {
      return const Center(child: CircularProgressIndicator());
    }
    if (snapshot.hasError) {
      return ErrorMessage(message: '${snapshot.error}', onRetry: _retry);
    }
    final cast = snapshot.data?.cast ?? [];
    if (cast.isEmpty) {
      return const Center(child: Text('Elenco não disponível'));
    }
    return ListView.separated(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      itemCount: cast.length,
      separatorBuilder: (context, index) => const SizedBox(width: 12),
      itemBuilder: (context, index) => CastCard(member: cast[index]),
    );
  }
}
