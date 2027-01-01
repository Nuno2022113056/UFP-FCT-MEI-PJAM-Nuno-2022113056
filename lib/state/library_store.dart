import 'package:flutter/foundation.dart';
import 'package:pjam_movie_tracker/models/movie.dart';
import 'package:pjam_movie_tracker/services/sqlite_db.dart';

/// Estado partilhado: os filmes que o utilizador guardou.
class LibraryStore extends ChangeNotifier {
  final SqliteDB _db = SqliteDB.sqlite;
  List<Movie> _movies = [];

  List<Movie> get watched =>
      _movies.where((m) => m.status == MovieStatus.watched).toList();

  List<Movie> get planned =>
      _movies.where((m) => m.status == MovieStatus.planned).toList();

  /// Devolve o filme guardado, ou null se não estiver em nenhuma lista.
  Movie? find(int id) {
    for (final movie in _movies) {
      if (movie.id == id) return movie;
    }
    return null;
  }

  double? get averageRating {
    final rated = watched.where((m) => m.rating != null).toList();
    if (rated.isEmpty) return null;

    var total = 0;
    for (final movie in rated) {
      total += movie.rating!;
    }
    return total / rated.length;
  }

  Movie? get favorite {
    Movie? best;
    for (final movie in watched) {
      if (movie.rating != null && movie.rating! > (best?.rating ?? 0)) {
        best = movie;
      }
    }
    return best;
  }

  /// Lê os filmes da base de dados e avisa os ecrãs.
  Future<void> loadMovies() async {
    _movies = await _db.readAll();
    notifyListeners();
  }

  /// Põe o filme na lista, muda-o de lista ou, se já lá estava, tira-o.
  Future<void> toggle(Movie movie, MovieStatus status) async {
    final saved = find(movie.id);

    if (saved == null) {
      await _db.create(movie.fromCopy(status: status));
    } else if (saved.status == status) {
      await _db.delete(movie.id);
    } else {
      await _db.update(saved.fromCopy(status: status));
    }
    await loadMovies();
  }

  Future<void> rate(Movie movie, int rating) async {
    final saved = find(movie.id);
    if (saved == null) return;

    await _db.update(saved.fromCopy(rating: rating));
    await loadMovies();
  }
}
