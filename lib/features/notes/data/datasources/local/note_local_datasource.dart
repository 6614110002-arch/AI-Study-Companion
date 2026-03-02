import 'package:sqflite/sqflite.dart' hide DatabaseException;
import 'package:path/path.dart';
import '../../../../../core/error/exceptions.dart';
import '../../../../../core/utils/constants.dart';
import '../../models/note_model.dart';

abstract class NoteLocalDatasource {
  Future<List<NoteModel>> getAllNotes();
  Future<NoteModel> getNoteById(int id);
  Future<void> insertNote(NoteModel note);
  Future<void> updateNote(NoteModel note);
  Future<void> deleteNote(int id);
  Future<List<NoteModel>> searchNotes(String query);
}

class NoteLocalDatasourceImpl implements NoteLocalDatasource {
  static Database? _database;

  // ── Database Init ─────────────────────────────
  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, AppConstants.dbName);

    return await openDatabase(
      path,
      version: AppConstants.dbVersion,
      onCreate: _createTable,
    );
  }

  Future<void> _createTable(Database db, int version) async {
    await db.execute('''
      CREATE TABLE ${AppConstants.notesTable} (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        title TEXT NOT NULL,
        content TEXT NOT NULL,
        extracted_text TEXT,
        summary TEXT,
        created_at TEXT NOT NULL,
        updated_at TEXT NOT NULL
      )
    ''');
  }

  // ── CRUD Operations ───────────────────────────
  @override
  Future<List<NoteModel>> getAllNotes() async {
    try {
      final db = await database;
      final maps = await db.query(
        AppConstants.notesTable,
        orderBy: 'updated_at DESC',
      );
      return maps.map((map) => NoteModel.fromMap(map)).toList();
    } catch (e) {
      throw DatabaseException(message: 'Failed to get notes: $e');
    }
  }

  @override
  Future<NoteModel> getNoteById(int id) async {
    try {
      final db = await database;
      final maps = await db.query(
        AppConstants.notesTable,
        where: 'id = ?',
        whereArgs: [id],
        limit: 1,
      );
      if (maps.isEmpty) {
        throw DatabaseException(message: 'Note with id $id not found.');
      }
      return NoteModel.fromMap(maps.first);
    } catch (e) {
      throw DatabaseException(message: 'Failed to get note: $e');
    }
  }

  @override
  Future<void> insertNote(NoteModel note) async {
    try {
      final db = await database;
      await db.insert(
        AppConstants.notesTable,
        note.toMap(),
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
    } catch (e) {
      throw DatabaseException(message: 'Failed to insert note: $e');
    }
  }

  @override
  Future<void> updateNote(NoteModel note) async {
    try {
      final db = await database;
      await db.update(
        AppConstants.notesTable,
        note.toMap(),
        where: 'id = ?',
        whereArgs: [note.id],
      );
    } catch (e) {
      throw DatabaseException(message: 'Failed to update note: $e');
    }
  }

  @override
  Future<void> deleteNote(int id) async {
    try {
      final db = await database;
      await db.delete(
        AppConstants.notesTable,
        where: 'id = ?',
        whereArgs: [id],
      );
    } catch (e) {
      throw DatabaseException(message: 'Failed to delete note: $e');
    }
  }

  @override
  Future<List<NoteModel>> searchNotes(String query) async {
    try {
      final db = await database;
      final maps = await db.query(
        AppConstants.notesTable,
        where: 'title LIKE ? OR content LIKE ?',
        whereArgs: ['%$query%', '%$query%'],
        orderBy: 'updated_at DESC',
      );
      return maps.map((map) => NoteModel.fromMap(map)).toList();
    } catch (e) {
      throw DatabaseException(message: 'Failed to search notes: $e');
    }
  }
}