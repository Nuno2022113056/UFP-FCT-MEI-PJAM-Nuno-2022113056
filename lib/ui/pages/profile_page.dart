import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:pjam_movie_tracker/state/library_store.dart';
import 'package:pjam_movie_tracker/state/profile_store.dart';
import 'package:pjam_movie_tracker/ui/app_theme.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  bool _isDark = true;

  @override
  Widget build(BuildContext context) {
    final store = context.watch<LibraryStore>();
    final profile = context.watch<ProfileStore>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Perfil'),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () => setState(() => _isDark = !_isDark),
            icon: Icon(_isDark ? Icons.dark_mode : Icons.light_mode),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const SizedBox(height: 16),
          const Center(
            child: CircleAvatar(
              radius: 60,
              backgroundColor: AppTheme.card,
              child: Icon(Icons.person, size: 64),
            ),
          ),
          const SizedBox(height: 12),
          Center(
            child: Text(profile.name, style: const TextStyle(fontSize: 18)),
          ),
          if (profile.bio.isNotEmpty) ...[
            const SizedBox(height: 4),
            Text(
              profile.bio,
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.white60),
            ),
          ],
          const SizedBox(height: 24),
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
          _StatTile(
            label: 'Género Favorito',
            value: profile.favoriteGenre ?? '—',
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
      color: AppTheme.card,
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
                style: const TextStyle(
                  color: AppTheme.accent,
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
