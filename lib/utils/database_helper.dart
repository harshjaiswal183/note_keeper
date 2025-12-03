import 'dart:async';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/note.dart';

class DatabaseHelper {
  static Database? _database;
  static const String tableNote = 'noteTable';

  Future<Database> get database async {
    _database ??= await initializeDatabase();
    return _database!;
  }

  Future<Database> initializeDatabase() async {
    final path = join(await getDatabasesPath(), 'notes.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute(
            'CREATE TABLE $tableNote (id INTEGER PRIMARY KEY AUTOINCREMENT, title TEXT, description TEXT, priority INTEGER, date TEXT)');
      },
    );
  }

  Future<int> insertNote(Note note) async {
    final db = await database;
    return await db.insert(tableNote, note.toMap());
  }

  Future<int> updateNote(Note note) async {
    final db = await database;
    return await db.update(
      tableNote,
      note.toMap(),
      where: 'id = ?',
      whereArgs: [note.id],
    );
  }

  Future<int> deleteNote(int? id) async {
    final db = await database;
    return await db.delete(tableNote, where: 'id = ?', whereArgs: [id]);
  }

  Future<List<Note>> getNoteList() async {
    final db = await database;
    final result = await db.query(tableNote);

    return result.map((e) => Note.fromMapObject(e)).toList();
  }
}
