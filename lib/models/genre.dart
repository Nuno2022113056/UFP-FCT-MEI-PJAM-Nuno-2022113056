class Genre {
  final int id;
  final String name;

  const Genre(this.id, this.name);

  // Os ids são os que o TMDB usa para cada género.
  static const List<Genre> all = [
    Genre(28, 'Ação'),
    Genre(16, 'Animação'),
    Genre(35, 'Comédia'),
    Genre(18, 'Drama'),
    Genre(878, 'Ficção científica'),
    Genre(27, 'Terror'),
  ];
}
