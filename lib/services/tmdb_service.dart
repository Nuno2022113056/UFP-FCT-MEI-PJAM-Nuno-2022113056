import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:pjam_movie_tracker/exceptions/tmdb_exception.dart';
import 'package:pjam_movie_tracker/models/movie.dart';
import 'package:pjam_movie_tracker/models/movie_details.dart';

class TmdbService {
  static const String _token = String.fromEnvironment('TMDB_TOKEN');
  static const String _baseUrl = 'https://api.themoviedb.org/3';

  Map<String, String> get _headers => {
    'Authorization': 'Bearer $_token',
    'accept': 'application/json',
  };

  Future<Map<String, dynamic>> _getJson(
    String path, [
    Map<String, String>? query,
  ]) async {
    if (_token.isEmpty) {
      throw TmdbException('Falta o token do TMDB (ver o README)');
    }
    final uri = Uri.parse('$_baseUrl$path')
        .replace(queryParameters: {'language': 'pt-PT', ...?query});

    final http.Response response;
    try {
      response = await http.get(uri, headers: _headers);
    } on http.ClientException {
      throw TmdbException('Sem ligação ao TMDB. Verifica a internet.');
    }

    if (response.statusCode == 200) {
      return jsonDecode(response.body) as Map<String, dynamic>;
    } else {
      throw TmdbException('Erro do TMDB (código ${response.statusCode})');
    }
  }

  Future<List<Movie>> _getMovies(
    String path, [
    Map<String, String>? query,
  ]) async {
    final data = await _getJson(path, query);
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

  Future<List<Movie>> getByGenre(int genreId) => _getMovies('/discover/movie', {
    'with_genres': '$genreId',
    'sort_by': 'popularity.desc',
  });

  Future<MovieDetails> getMovieDetails(int id) async {
    final data = await _getJson('/movie/$id', {
      'append_to_response': 'credits',
    });
    return MovieDetails.fromJson(data);
  }
}
