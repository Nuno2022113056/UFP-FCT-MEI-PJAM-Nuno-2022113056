import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:pjam_movie_tracker/state/library_store.dart';
import 'package:pjam_movie_tracker/state/profile_store.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Perfil'),
        centerTitle: true,
        actions: [
          Consumer<ProfileStore>(
            builder: (context, profile, child) => IconButton(
              tooltip: 'Mudar tema',
              onPressed: () => profile.setDark(!profile.isDark),
              icon: Icon(profile.isDark ? Icons.dark_mode : Icons.light_mode),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildUser(),
          _buildStats(),
          const SizedBox(height: 16),
          Text(
            'This product uses the TMDB API but is not endorsed or certified '
            'by TMDB.\nwww.themoviedb.org',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 12,
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUser() {
    return Consumer<ProfileStore>(
      builder: (context, profile, child) {
        final colors = Theme.of(context).colorScheme;

        return Column(
          children: [
            const SizedBox(height: 16),
            CircleAvatar(
              radius: 60,
              backgroundColor: colors.surfaceContainer,
              child: const Icon(Icons.person, size: 64),
            ),
            const SizedBox(height: 12),
            Text(profile.name, style: const TextStyle(fontSize: 18)),
            if (profile.bio.isNotEmpty)
              Text(
                profile.bio,
                textAlign: TextAlign.center,
                style: TextStyle(color: colors.onSurfaceVariant),
              ),
            const SizedBox(height: 24),
            _StatTile(
              label: 'Género Favorito',
              value: profile.favoriteGenre ?? '—',
            ),
          ],
        );
      },
    );
  }

  Widget _buildStats() {
    return Consumer<LibraryStore>(
      builder: (context, store, child) => Column(
        children: [
          _StatTile(
            label: 'Nº Filmes Assistidos',
            value: '${store.watched.length}',
          ),
          _StatTile(label: 'Planeio Ver', value: '${store.planned.length}'),
          _StatTile(
            label: 'Nota Média Dada',
            value: store.averageRating?.toStringAsFixed(1) ?? '—',
          ),
          _StatTile(
            label: 'Filme Favorito',
            value: store.favorite?.title ?? '—',
          ),
        ],
      ),
    );
  }
}

class _StatTile extends StatelessWidget {
  final String label;
  final String value;

  const _StatTile({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Theme.of(context).colorScheme.surfaceContainer,
      margin: const EdgeInsets.only(bottom: 8),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Text(label),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                value,
                textAlign: TextAlign.end,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: Theme.of(context).colorScheme.primary,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
