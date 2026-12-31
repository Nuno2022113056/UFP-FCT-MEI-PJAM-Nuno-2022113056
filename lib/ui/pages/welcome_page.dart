import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:pjam_movie_tracker/models/genre.dart';
import 'package:pjam_movie_tracker/models/movie.dart';
import 'package:pjam_movie_tracker/services/tmdb_service.dart';
import 'package:pjam_movie_tracker/state/profile_store.dart';
import 'package:pjam_movie_tracker/ui/app_theme.dart';
import 'package:pjam_movie_tracker/ui/home_shell.dart';
import 'package:pjam_movie_tracker/ui/widgets/movie_row.dart';

class WelcomePage extends StatefulWidget {
  const WelcomePage({super.key});

  @override
  State<WelcomePage> createState() => _WelcomePageState();
}

class _WelcomePageState extends State<WelcomePage> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _name;
  late final TextEditingController _email;
  late final TextEditingController _bio;
  late final Future<List<Movie>> _nowPlaying;
  late String? _genre;
  late bool _showTrending;
  late bool _showNowPlaying;
  late bool _showRatings;

  @override
  void initState() {
    super.initState();
    final profile = context.read<ProfileStore>();
    _name = TextEditingController(text: profile.name);
    _email = TextEditingController(text: profile.email);
    _bio = TextEditingController(text: profile.bio);
    _genre = profile.favoriteGenre;
    _showTrending = profile.showTrending;
    _showNowPlaying = profile.showNowPlaying;
    _showRatings = profile.showRatings;
    _nowPlaying = TmdbService().getNowPlaying();
  }

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _bio.dispose();
    super.dispose();
  }

  String? _validateName(String? value) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return 'Escreve o teu nome';
    if (text.length < 2) return 'O nome é demasiado curto';
    return null;
  }

  String? _validateEmail(String? value) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return null;
    final isValid = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(text);
    return isValid ? null : 'Email inválido';
  }

  Future<void> _enter() async {
    if (!_formKey.currentState!.validate()) return;

    await context.read<ProfileStore>().save(
      name: _name.text.trim(),
      email: _email.text.trim(),
      bio: _bio.text.trim(),
      favoriteGenre: _genre,
      showTrending: _showTrending,
      showNowPlaying: _showNowPlaying,
      showRatings: _showRatings,
    );

    if (!mounted) return;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const HomeShell()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 32),
              const CircleAvatar(
                radius: 56,
                backgroundColor: AppTheme.accent,
                child: Icon(Icons.movie, size: 56, color: Colors.white),
              ),
              const SizedBox(height: 16),
              Text(
                'PJAM Movie Tracker',
                style: Theme.of(context).textTheme.headlineSmall
                    ?.copyWith(fontWeight: FontWeight.bold),
              ),
              Padding(padding: const EdgeInsets.all(24), child: _buildForm()),
              MovieRow(title: 'Novidades', future: _nowPlaying),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildForm() {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextFormField(
            controller: _name,
            validator: _validateName,
            textInputAction: TextInputAction.next,
            decoration: _decoration('Nome', Icons.person_outline),
          ),
          const SizedBox(height: 16),
          TextFormField(
            controller: _email,
            validator: _validateEmail,
            keyboardType: TextInputType.emailAddress,
            textInputAction: TextInputAction.next,
            decoration: _decoration('Email (opcional)', Icons.mail_outline),
          ),
          const SizedBox(height: 16),
          TextFormField(
            controller: _bio,
            maxLength: 80,
            maxLines: 2,
            decoration: _decoration(
              'Sobre mim (opcional)',
              Icons.edit_outlined,
            ),
          ),
          const SizedBox(height: 8),
          DropdownButtonFormField<String>(
            initialValue: _genre,
            isExpanded: true,
            decoration: _decoration('Género favorito', Icons.local_movies),
            items: [
              for (final genre in Genre.all)
                DropdownMenuItem(value: genre.name, child: Text(genre.name)),
            ],
            onChanged: (value) => setState(() => _genre = value),
          ),
          const SizedBox(height: 16),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('Tema escuro'),
            value: context.watch<ProfileStore>().isDark,
            onChanged: (value) => context.read<ProfileStore>().setDark(value),
          ),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('Mostrar Destaques na Home'),
            value: _showTrending,
            onChanged: (value) => setState(() => _showTrending = value),
          ),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('Mostrar Novidades na Home'),
            value: _showNowPlaying,
            onChanged: (value) => setState(() => _showNowPlaying = value),
          ),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('Mostrar a minha nota nas Listas'),
            value: _showRatings,
            onChanged: (value) => setState(() => _showRatings = value),
          ),
          const SizedBox(height: 24),
          FilledButton(
            onPressed: _enter,
            style: FilledButton.styleFrom(
              backgroundColor: AppTheme.accent,
              foregroundColor: Colors.white,
              minimumSize: const Size.fromHeight(52),
            ),
            child: const Text('ENTRAR'),
          ),
        ],
      ),
    );
  }

  InputDecoration _decoration(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon),
      filled: true,
      fillColor: Theme.of(context).colorScheme.surfaceContainer,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
    );
  }
}
