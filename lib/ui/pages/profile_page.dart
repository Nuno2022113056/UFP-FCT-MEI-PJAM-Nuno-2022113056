import 'package:flutter/material.dart';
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
        children: const [
          SizedBox(height: 16),
          Center(
            child: CircleAvatar(
              radius: 60,
              backgroundColor: AppTheme.card,
              child: Icon(Icons.person, size: 64),
            ),
          ),
          SizedBox(height: 12),
          Center(child: Text('Nuno Silva', style: TextStyle(fontSize: 18))),
          SizedBox(height: 24),
          _StatTile(label: 'Nº Filmes Assistidos', value: '12'),
          _StatTile(label: 'Nota Média Dada', value: '8.4'),
          _StatTile(label: 'Filme Favorito', value: 'Interstellar'),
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
      child: ListTile(
        title: Text(label),
        trailing: Text(
          value,
          style: const TextStyle(
            color: AppTheme.accent,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
