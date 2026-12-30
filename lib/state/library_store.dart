import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:pjam_movie_tracker/models/movie.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LibraryStore extends ChangeNotifier {
  static const String _watchedKey = 'watched';
  static const String _plannedKey = 'planned';
  static const String _ratingsKey = 'ratings';

  final SharedPreferences _prefs;
  final List<Movie> _watched;
  final List<Movie> _planned;
  final Map<int, int> _ratings;

  LibraryStore(this._prefs)
    : _watched = _readMovies(_prefs, _watchedKey),
      _planned = _readMovies(_prefs, _plannedKey),
      _ratings = _readRatings(_prefs);

  List<Movie> get watched => List.unmodifiable(_watched);
  List<Movie> get planned => List.unmodifiable(_planned);

  bool isWatched(int id) => _watched.any((m) => m.id == id);
  bool isPlanned(int id) => _planned.any((m) => m.id == id);
  int? ratingOf(int id) => _ratings[id];

  double? get averageRating {
    if (_ratings.isEmpty) return null;
    final total = _ratings.values.reduce((a, b) => a + b);
    return total / _ratings.length;
  }

  Movie? get favorite {
    Movie? best;
    var bestRating = 0;
    for (final movie in _watched) {
      final rating = _ratings[movie.id] ?? 0;
      if (rating > bestRating) {
        best = movie;
        bestRating = rating;
      }
    }
    return best;
  }

  Future<void> toggleWatched(Movie movie) =>
      _toggle(movie, target: _watched, other: _planned);

  Future<void> togglePlanned(Movie movie) =>
      _toggle(movie, target: _planned, other: _watched);

  Future<void> rate(int id, int rating) async {
    if (!isWatched(id)) return;
    _ratings[id] = rating;
    notifyListeners();
    await _save();
  }

  Future<void> _toggle(
    Movie movie, {
    required List<Movie> target,
    required List<Movie> other,
  }) async {
    if (target.any((m) => m.id == movie.id)) {
      target.removeWhere((m) => m.id == movie.id);
    } else {
      target.insert(0, movie);
      other.removeWhere((m) => m.id == movie.id);
    }
    // Só os filmes vistos podem ter nota.
    _ratings.removeWhere((id, _) => !isWatched(id));
    notifyListeners();
    await _save();
  }

  Future<void> _save() async {
    await _prefs.setStringList(_watchedKey, _encodeMovies(_watched));
    await _prefs.setStringList(_plannedKey, _encodeMovies(_planned));
    await _prefs.setString(
      _ratingsKey,
      jsonEncode(_ratings.map((id, rating) => MapEntry('$id', rating))),
    );
  }

  static List<String> _encodeMovies(List<Movie> movies) =>
      movies.map((m) => jsonEncode(m.toJson())).toList();

  static List<Movie> _readMovies(SharedPreferences prefs, String key) {
    final saved = prefs.getStringList(key) ?? [];
    return saved
        .map((s) => Movie.fromJson(jsonDecode(s) as Map<String, dynamic>))
        .toList();
  }

  static Map<int, int> _readRatings(SharedPreferences prefs) {
    final saved = prefs.getString(_ratingsKey);
    if (saved == null) return {};
    final data = jsonDecode(saved) as Map<String, dynamic>;
    return data.map((id, rating) => MapEntry(int.parse(id), rating as int));
  }
}
