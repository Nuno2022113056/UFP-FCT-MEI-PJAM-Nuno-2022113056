class TmdbException implements Exception {
  final String message;

  TmdbException(this.message);

  @override
  String toString() => message;
}
