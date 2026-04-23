// This file handles all CRUD operations.
// Singleton model is used ie only one database connection is used.

import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/movie.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init(); // Private constructor

  Future<Database> get database async {
    if(_database != null) return _database!;
    _database = await _initDB('elokuvakirjasto.db');
    return _database!;
  }

  Future<Database>_initDB(String filePath) async {
    final dbPath = await getDatabasesPath(); // Devices database directory
    final path = join(dbPath, filePath); // Complete path to file.

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB, // in called, when database is created for the first time.
    );
  }

  // Creates databse table on first run.
  Future _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE movies (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        title TEXT NOT NULL,
        coverImageUrl TEXT,
        directors TEXT,
        genres TEXT,
        mainActors TEXT,
        duration INTEGER,
        releaseYear INTEGER,
        formats TEXT,
        language TEXT,
        subtitles TEXT,
        collection TEXT
      )
      ''');
  }

  // Creates a new movie
  Future<int> insertMovie(Movie movie) async {
    final db = await database;
    return await db.insert('movies', movie.toMap());
  }

  // Reads all movies in the database
  Future<List<Movie>> getMovies() async {
    final db = await database;
    final result = await db.query('movies', orderBy: 'title ASC');
    return result.map((map) => Movie.fromMap(map)).toList();
  }

  // Updates movies details
  Future<int> updateMovie(Movie movie) async {
    final db = await database;
    return await db.update(
      'movies',
      movie.toMap(),
      where: 'id = ?',
      whereArgs: [movie.id],
    );
  }

  // Deletes movie from the database.
  Future<int> deleteMovie(int id) async {
    final db = await database;
    return await db.delete('movies', where: 'id = ?', whereArgs: [id]);
  }
}