import 'package:flutter/material.dart';
import 'package:pjam_movie_tracker/models/genre.dart';
import 'package:pjam_movie_tracker/models/movie.dart';
import 'package:pjam_movie_tracker/services/tmdb_service.dart';
import 'package:pjam_movie_tracker/ui/app_theme.dart';
import 'package:pjam_movie_tracker/ui/widgets/movie_grid.dart';
import 'package:pjam_movie_tracker/ui/widgets/movie_row.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final TmdbService _service = TmdbService();
  final TextEditingController _controller = TextEditingController();
  final Map<int, Future<List<Movie>>> _moviesByGenre = {};
  Future<List<Movie>>? _results;
  Genre? _selectedGenre;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  // Cada género só é pedido ao TMDB uma vez.
  Future<List<Movie>> _moviesOf(Genre genre) =>
      _moviesByGenre.putIfAbsent(genre.id, () => _service.getByGenre(genre.id));

  void _search() {
    final query = _controller.text.trim();
    setState(() {
      _selectedGenre = null;
      _results = query.isEmpty ? null : _service.searchMovies(query);
    });
  }

  void _clear() {
    _controller.clear();
    setState(() => _results = null);
  }

  void _selectGenre(Genre genre, bool selected) {
    _controller.clear();
    setState(() {
      _results = null;
      _selectedGenre = selected ? genre : null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pesquisa')),
      body: Column(
        children: [
          _buildSearchField(),
          _buildGenreChips(),
          Expanded(child: _buildContent()),
        ],
      ),
    );
  }

  Widget _buildSearchField() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: TextField(
        controller: _controller,
        textInputAction: TextInputAction.search,
        onSubmitted: (_) => _search(),
        decoration: InputDecoration(
          hintText: 'Pesquisar por título',
          filled: true,
          fillColor: AppTheme.card,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          prefixIcon: IconButton(
            onPressed: _search,
            icon: const Icon(Icons.search),
          ),
          suffixIcon: IconButton(
            onPressed: _clear,
            icon: const Icon(Icons.close),
          ),
        ),
      ),
    );
  }

  Widget _buildGenreChips() {
    return SizedBox(
      height: 48,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: Genre.all.length,
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemBuilder: (context, i) {
          final genre = Genre.all[i];
          return Center(
            child: ChoiceChip(
              label: Text(genre.name),
              selected: _selectedGenre == genre,
              onSelected: (selected) => _selectGenre(genre, selected),
            ),
          );
        },
      ),
    );
  }

  Widget _buildContent() {
    final results = _results;
    if (results != null) return FutureMovieGrid(future: results);

    final genre = _selectedGenre;
    if (genre != null) return FutureMovieGrid(future: _moviesOf(genre));

    return ListView.builder(
      itemCount: Genre.all.length,
      itemBuilder: (context, i) {
        final genre = Genre.all[i];
        return MovieRow(title: genre.name, future: _moviesOf(genre));
      },
    );
  }
}
