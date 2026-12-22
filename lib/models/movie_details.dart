import 'package:pjam_movie_tracker/models/cast_member.dart';

class MovieDetails {
  final int runtime;
  final List<String> genres;
  final List<String> directors;
  final List<CastMember> cast;

  const MovieDetails({
    required this.runtime,
    required this.genres,
    required this.directors,
    required this.cast,
  });

  factory MovieDetails.fromJson(Map<String, dynamic> json) {
    final credits = json['credits'] as Map<String, dynamic>? ?? {};
    final genres = json['genres'] as List<dynamic>? ?? [];
    final cast = credits['cast'] as List<dynamic>? ?? [];
    final crew = credits['crew'] as List<dynamic>? ?? [];

    return MovieDetails(
      runtime: (json['runtime'] as int?) ?? 0,
      genres: genres.map((g) => g['name'] as String).toList(),
      directors: crew
          .where((p) => p['job'] == 'Director')
          .map((p) => p['name'] as String)
          .toList(),
      cast: cast
          .take(15)
          .map((p) => CastMember.fromJson(p as Map<String, dynamic>))
          .toList(),
    );
  }

  String get formattedRuntime {
    if (runtime == 0) return '';
    final hours = runtime ~/ 60;
    final minutes = runtime % 60;
    return hours == 0 ? '${minutes}min' : '${hours}h ${minutes}min';
  }
}
