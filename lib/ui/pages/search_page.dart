import 'package:flutter/material.dart';
import 'package:pjam_movie_tracker/models/genre.dart';
import 'package:pjam_movie_tracker/models/movie.dart';
import 'package:pjam_movie_tracker/services/tmdb_service.dart';
import 'package:pjam_movie_tracker/ui/widgets/error_message.dart';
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
  Future<List<Movie>>? _results;
  Genre? _selectedGenre;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _search() {
    final query = _controller.text.trim();
    setState(() {
      _selectedGenre = null;
      _results = query.isEmpty ? null : _service.searchMovies(query);
    });
  }

  void _clear() {
    _controller.clear();
    _search();
  }

  void _selectGenre(Genre genre, bool selected) {
    _controller.clear();
    setState(() {
      _selectedGenre = selected ? genre : null;
      _results = selected ? _service.getByGenre(genre.id) : null;
    });
  }

  void _retry() {
    final genre = _selectedGenre;
    if (genre != null) {
      _selectGenre(genre, true);
    } else {
      _search();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pesquisa')),
      body: Column(
        children: [
          _buildSearchField(),
          _buildGenreChips(),
          Expanded(
            child: _results == null ? _buildGenreRows() : _buildResults(),
          ),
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
        onSubmitted: (value) => _search(),
        decoration: InputDecoration(
          hintText: 'Pesquisar por título',
          filled: true,
          fillColor: Theme.of(context).colorScheme.surfaceContainer,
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
        separatorBuilder: (context, index) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final genre = Genre.all[index];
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

  /// Sem pesquisa: uma fila de filmes por género.
  Widget _buildGenreRows() {
    return SingleChildScrollView(
      child: Column(
        children: [
          for (final genre in Genre.all)
            MovieRow(
              title: genre.name,
              loadMovies: () => _service.getByGenre(genre.id),
            ),
        ],
      ),
    );
  }

  /// Com pesquisa ou género escolhido: a grelha de resultados.
  Widget _buildResults() {
    return FutureBuilder<List<Movie>>(
      future: _results,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        } else if (snapshot.hasError) {
          return ErrorMessage(message: '${snapshot.error}', onRetry: _retry);
        }

        final movies = snapshot.data!;
        return MovieGrid(movies: movies, emptyText: 'Sem resultados');
      },
    );
  }
}
