import 'package:sqflite/sqflite.dart';
import 'package:pjam_movie_tracker/models/movie.dart';

/// Cria a base de dados e faz as operações CRUD dos filmes guardados.
class SqliteDB {
  static final SqliteDB sqlite = SqliteDB._internal();
  static Database? _db;
  static const String _dbName = 'movies.db';
  static const String _moviesTableName = 'movies';

  // Construtor privado: só existe uma instância, a [sqlite].
  SqliteDB._internal();

  Future<Database> get database async {
    if (_db != null) {
      return _db!;
    }

    _db = await _initDB();
    return _db!;
  }

  Future<Database> _initDB() async {
    final dbPath = await getDatabasesPath();
    final dbFile = '$dbPath/$_dbName';
    return await openDatabase(dbFile, version: 1, onCreate: _createDatabase);
  }

  /// Só corre na primeira vez, quando o ficheiro ainda não existe.
  Future<void> _createDatabase(Database db, int version) async {
    await db.execute('''
      CREATE TABLE $_moviesTableName (
        id INTEGER PRIMARY KEY,
        title TEXT NOT NULL,
        poster_path TEXT,
        backdrop_path TEXT,
        overview TEXT NOT NULL,
        vote_average REAL NOT NULL,
        release_date TEXT NOT NULL,
        my_status TEXT NOT NULL,
        my_rating INTEGER,
        created_time TEXT NOT NULL
      )
    ''');
  }

  Future<void> create(Movie movie) async {
    final db = await sqlite.database;
    await db.insert(_moviesTableName, {
      ...movie.toJson(),
      'created_time': DateTime.now().toIso8601String(),
    }, conflictAlgorithm: ConflictAlgorithm.replace);
  }

  Future<List<Movie>> readAll() async {
    final db = await sqlite.database;
    const orderBy = 'created_time DESC';
    final result = await db.query(_moviesTableName, orderBy: orderBy);
    return result.map((json) => Movie.fromJson(json)).toList();
  }

  Future<int> update(Movie movie) async {
    final db = await sqlite.database;
    return await db.update(
      _moviesTableName,
      movie.toJson(),
      where: 'id = ?',
      whereArgs: [movie.id],
    );
  }

  Future<int> delete(int id) async {
    final db = await sqlite.database;
    return await db.delete(_moviesTableName, where: 'id = ?', whereArgs: [id]);
  }
}
