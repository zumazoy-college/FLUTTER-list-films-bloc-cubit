import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/movie_model.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('movies.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    try {
      final dbPath = await getDatabasesPath();
      final path = join(dbPath, filePath);
      return await openDatabase(path, version: 1, onCreate: _createDB);
    } catch (e) {
      throw Exception('Ошибка инициализации базы данных: $e');
    }
  }

  Future<void> _createDB(Database db, int version) async {
    try {
      await db.execute('''
        CREATE TABLE movies (
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          title TEXT NOT NULL,
          director TEXT NOT NULL,
          year INTEGER NOT NULL,
          genre TEXT NOT NULL,
          description TEXT,
          rating REAL,
          imagePath TEXT,
          position INTEGER NOT NULL
        )
      ''');
    } catch (e) {
      throw Exception('Ошибка создания таблицы: $e');
    }
  }

  Future<int> createMovie(Movie movie) async {
    final db = await database;
    try {
      return await db.insert('movies', movie.toMap());
    } catch (e) {
      throw Exception('Ошибка добавления фильма: $e');
    }
  }

  Future<List<Movie>> getMovies() async {
    final db = await database;
    try {
      final result = await db.query('movies', orderBy: 'position');
      return result.map((json) => Movie.fromMap(json)).toList();
    } catch (e) {
      throw Exception('Ошибка загрузки фильмов: $e');
    }
  }

  Future<int> updateMovie(Movie movie) async {
    final db = await database;
    try {
      return await db.update(
        'movies',
        movie.toMap(),
        where: 'id = ?',
        whereArgs: [movie.id],
      );
    } catch (e) {
      throw Exception('Ошибка обновления фильма: $e');
    }
  }

  Future<int> deleteMovie(int id) async {
    final db = await database;
    try {
      return await db.delete('movies', where: 'id = ?', whereArgs: [id]);
    } catch (e) {
      throw Exception('Ошибка удаления фильма: $e');
    }
  }

  Future<void> reorderMovies(List<Movie> movies) async {
    final db = await database;
    try {
      final batch = db.batch();
      for (int i = 0; i < movies.length; i++) {
        final movie = movies[i].copyWith(position: i);
        batch.update(
          'movies',
          movie.toMap(),
          where: 'id = ?',
          whereArgs: [movie.id],
        );
      }
      await batch.commit();
    } catch (e) {
      throw Exception('Ошибка обновления порядка: $e');
    }
  }

  Future<void> close() async {
    final db = await database;
    try {
      await db.close();
    } catch (e) {
      throw Exception('Ошибка закрытия базы данных: $e');
    }
  }
}
