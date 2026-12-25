import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:pjam_movie_tracker/models/movie.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LibraryStore extends ChangeNotifier {
  static const String _watchedKey = 'watched';
  static const String _plannedKey = 'planned';

  final SharedPreferences _prefs;
  final List<Movie> _watched;
  final List<Movie> _planned;

  LibraryStore(this._prefs)
    : _watched = _read(_prefs, _watchedKey),
      _planned = _read(_prefs, _plannedKey);

  List<Movie> get watched => List.unmodifiable(_watched);
  List<Movie> get planned => List.unmodifiable(_planned);

  bool isWatched(int id) => _watched.any((m) => m.id == id);
  bool isPlanned(int id) => _planned.any((m) => m.id == id);

  Future<void> toggleWatched(Movie movie) =>
      _toggle(movie, target: _watched, other: _planned);

  Future<void> togglePlanned(Movie movie) =>
      _toggle(movie, target: _planned, other: _watched);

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
    notifyListeners();
    await _write(_watchedKey, _watched);
    await _write(_plannedKey, _planned);
  }

  Future<void> _write(String key, List<Movie> movies) => _prefs.setStringList(
    key,
    movies.map((m) => jsonEncode(m.toJson())).toList(),
  );

  static List<Movie> _read(SharedPreferences prefs, String key) {
    final saved = prefs.getStringList(key) ?? [];
    return saved
        .map((s) => Movie.fromJson(jsonDecode(s) as Map<String, dynamic>))
        .toList();
  }
}
