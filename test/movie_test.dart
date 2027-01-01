import 'package:flutter_test/flutter_test.dart';
import 'package:pjam_movie_tracker/models/movie.dart';
import 'package:pjam_movie_tracker/models/movie_details.dart';

void main() {
  final json = {
    'id': 550,
    'title': 'Fight Club',
    'poster_path': '/poster.jpg',
    'backdrop_path': null,
    'overview': 'Sinopse',
    'vote_average': 8.4,
    'release_date': '1999-10-15',
  };

  group('Movie', () {
    test('é criado a partir do JSON da API', () {
      final movie = Movie.fromJson(json);

      expect(movie.title, 'Fight Club');
      expect(movie.year, '1999');
      expect(movie.posterUrl, 'https://image.tmdb.org/t/p/w500/poster.jpg');
      expect(movie.backdropUrl, isNull);
      expect(movie.status, isNull);
    });

    test('mantém o estado e a nota ao guardar e voltar a ler', () {
      final saved = Movie.fromJson(json)
          .fromCopy(status: MovieStatus.watched, rating: 9);
      final loaded = Movie.fromJson(saved.toJson());

      expect(loaded.id, 550);
      expect(loaded.status, MovieStatus.watched);
      expect(loaded.rating, 9);
    });

    test('perde a nota quando muda de lista', () {
      final watched = Movie.fromJson(json)
          .fromCopy(status: MovieStatus.watched, rating: 9);
      final planned = watched.fromCopy(status: MovieStatus.planned);

      expect(planned.status, MovieStatus.planned);
      expect(planned.rating, isNull);
    });
  });

  group('MovieDetails', () {
    test('lê o realizador e formata a duração', () {
      final details = MovieDetails.fromJson({
        'runtime': 139,
        'credits': {
          'crew': [
            {'name': 'David Fincher', 'job': 'Director'},
            {'name': 'Outra pessoa', 'job': 'Producer'},
          ],
        },
      });

      expect(details.directors, ['David Fincher']);
      expect(details.formattedRuntime, '2h 19min');
    });
  });
}
