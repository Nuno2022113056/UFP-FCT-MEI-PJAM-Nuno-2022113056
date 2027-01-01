enum MovieStatus { watched, planned }

class Movie {
  final int id;
  final String title;
  final String? posterPath;
  final String? backdropPath;
  final String overview;
  final double voteAverage;
  final String releaseDate;

  // Dados do utilizador: ficam a null nos filmes que vêm da API.
  final MovieStatus? status;
  final int? rating;

  const Movie({
    required this.id,
    required this.title,
    required this.posterPath,
    required this.backdropPath,
    required this.overview,
    required this.voteAverage,
    required this.releaseDate,
    this.status,
    this.rating,
  });

  /// Cria um filme a partir da API ou de uma linha da base de dados.
  factory Movie.fromJson(Map<String, dynamic> json) {
    final status = json['my_status'] as String?;

    return Movie(
      id: json['id'] as int,
      title: (json['title'] ?? '') as String,
      posterPath: json['poster_path'] as String?,
      backdropPath: json['backdrop_path'] as String?,
      overview: (json['overview'] ?? '') as String,
      voteAverage: (json['vote_average'] as num?)?.toDouble() ?? 0.0,
      releaseDate: (json['release_date'] ?? '') as String,
      status: status == null ? null : MovieStatus.values.byName(status),
      rating: json['my_rating'] as int?,
    );
  }

  /// Converte o filme numa linha da base de dados.
  Map<String, Object?> toJson() => {
    'id': id,
    'title': title,
    'poster_path': posterPath,
    'backdrop_path': backdropPath,
    'overview': overview,
    'vote_average': voteAverage,
    'release_date': releaseDate,
    'my_status': status?.name,
    'my_rating': rating,
  };

  /// Copia o filme com outro estado. A nota só passa se for indicada.
  Movie fromCopy({MovieStatus? status, int? rating}) => Movie(
    id: id,
    title: title,
    posterPath: posterPath,
    backdropPath: backdropPath,
    overview: overview,
    voteAverage: voteAverage,
    releaseDate: releaseDate,
    status: status ?? this.status,
    rating: rating,
  );

  String? get posterUrl =>
      posterPath == null ? null : 'https://image.tmdb.org/t/p/w500$posterPath';

  String? get backdropUrl => backdropPath == null
      ? null
      : 'https://image.tmdb.org/t/p/w780$backdropPath';

  String get year => releaseDate.length >= 4 ? releaseDate.substring(0, 4) : '';
}
