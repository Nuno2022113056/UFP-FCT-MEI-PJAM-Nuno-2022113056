import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:pjam_movie_tracker/models/movie.dart';

class TmdbService {
  static const String _token = String.fromEnvironment('TMDB_TOKEN');
  static const String _baseUrl = 'https://api.themoviedb.org/3';

  Map<String, String> get _headers => {
    'Authorization': 'Bearer $_token',
    'accept': 'application/json',
  };

  Future<List<Movie>> _getMovies(
    String path, [
    Map<String, String>? query,
  ]) async {
    final uri = Uri.parse('$_baseUrl$path')
        .replace(queryParameters: {'language': 'pt-PT', ...?query});
    final response = await http.get(uri, headers: _headers);
    if (response.statusCode != 200) {
      throw Exception('Erro TMDB: ${response.statusCode}');
    }
    final data = jsonDecode(response.body) as Map<String, dynamic>;
    final results = data['results'] as List<dynamic>;
    return results
        .map((e) => Movie.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<List<Movie>> getTrending() => _getMovies('/trending/movie/week');

  Future<List<Movie>> getNowPlaying() =>
      _getMovies('/movie/now_playing', {'region': 'PT'});

  Future<List<Movie>> searchMovies(String query) =>
      _getMovies('/search/movie', {'query': query});
}
