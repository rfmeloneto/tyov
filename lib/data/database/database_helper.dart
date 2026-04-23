import 'dart:async';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import 'package:thousand_year_vampire/domain/models/vampire.dart';
import 'package:thousand_year_vampire/domain/models/memory.dart';
import 'package:thousand_year_vampire/domain/models/experience.dart';
import 'package:thousand_year_vampire/domain/models/skill.dart';
import 'package:thousand_year_vampire/domain/models/resource.dart';
import 'package:thousand_year_vampire/domain/models/character.dart';
import 'package:thousand_year_vampire/domain/models/mark.dart';
import 'package:thousand_year_vampire/domain/models/journal_entry.dart';
import 'package:thousand_year_vampire/domain/models/prompt_visit.dart';

/// Helper singleton para persistência local com sqflite.
/// Armazena todo o estado do jogo de forma estruturada, permitindo
/// salvar e retomar a jornada do vampiro a qualquer momento.
class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('tyov.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  Future _createDB(Database db, int version) async {
    // Tabela principal do vampiro
    await db.execute('''
      CREATE TABLE vampires (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        currentName TEXT,
        originStory TEXT NOT NULL,
        currentPrompt INTEGER NOT NULL DEFAULT 1,
        isGameOver INTEGER NOT NULL DEFAULT 0,
        createdAt TEXT NOT NULL,
        updatedAt TEXT NOT NULL
      )
    ''');

    await db.execute('''
      CREATE TABLE memories (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        vampireId INTEGER NOT NULL,
        title TEXT NOT NULL,
        slotIndex INTEGER NOT NULL,
        isInDiary INTEGER NOT NULL DEFAULT 0,
        isStarred INTEGER NOT NULL DEFAULT 0,
        isForgotten INTEGER NOT NULL DEFAULT 0,
        createdAt TEXT NOT NULL,
        FOREIGN KEY (vampireId) REFERENCES vampires (id) ON DELETE CASCADE
      )
    ''');

    await db.execute('''
      CREATE TABLE experiences (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        memoryId INTEGER NOT NULL,
        content TEXT NOT NULL,
        orderIndex INTEGER NOT NULL,
        createdAt TEXT NOT NULL,
        FOREIGN KEY (memoryId) REFERENCES memories (id) ON DELETE CASCADE
      )
    ''');

    await db.execute('''
      CREATE TABLE skills (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        vampireId INTEGER NOT NULL,
        name TEXT NOT NULL,
        isChecked INTEGER NOT NULL DEFAULT 0,
        isLost INTEGER NOT NULL DEFAULT 0,
        createdAt TEXT NOT NULL,
        FOREIGN KEY (vampireId) REFERENCES vampires (id) ON DELETE CASCADE
      )
    ''');

    await db.execute('''
      CREATE TABLE resources (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        vampireId INTEGER NOT NULL,
        name TEXT NOT NULL,
        isStationary INTEGER NOT NULL DEFAULT 0,
        isLost INTEGER NOT NULL DEFAULT 0,
        createdAt TEXT NOT NULL,
        FOREIGN KEY (vampireId) REFERENCES vampires (id) ON DELETE CASCADE
      )
    ''');

    await db.execute('''
      CREATE TABLE characters (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        vampireId INTEGER NOT NULL,
        name TEXT NOT NULL,
        description TEXT NOT NULL,
        type INTEGER NOT NULL,
        isDead INTEGER NOT NULL DEFAULT 0,
        createdAt TEXT NOT NULL,
        FOREIGN KEY (vampireId) REFERENCES vampires (id) ON DELETE CASCADE
      )
    ''');

    await db.execute('''
      CREATE TABLE marks (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        vampireId INTEGER NOT NULL,
        description TEXT NOT NULL,
        createdAt TEXT NOT NULL,
        FOREIGN KEY (vampireId) REFERENCES vampires (id) ON DELETE CASCADE
      )
    ''');

    await db.execute('''
      CREATE TABLE journal_entries (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        vampireId INTEGER NOT NULL,
        promptNumber INTEGER NOT NULL,
        entryText TEXT NOT NULL,
        experienceText TEXT NOT NULL,
        createdAt TEXT NOT NULL,
        FOREIGN KEY (vampireId) REFERENCES vampires (id) ON DELETE CASCADE
      )
    ''');

    await db.execute('''
      CREATE TABLE prompt_visits (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        vampireId INTEGER NOT NULL,
        promptNumber INTEGER NOT NULL,
        entryLetter TEXT NOT NULL,
        createdAt TEXT NOT NULL,
        FOREIGN KEY (vampireId) REFERENCES vampires (id) ON DELETE CASCADE
      )
    ''');
  }

  // --- CRUD Vampires ---
  Future<int> createVampire(Vampire vampire) async {
    final db = await database;
    return await db.insert('vampires', vampire.toMap());
  }

  Future<Vampire?> getVampire(int id) async {
    final db = await database;
    final maps = await db.query('vampires', where: 'id = ?', whereArgs: [id]);
    if (maps.isNotEmpty) return Vampire.fromMap(maps.first);
    return null;
  }

  Future<List<Vampire>> getAllVampires() async {
    final db = await database;
    final maps = await db.query('vampires', orderBy: 'updatedAt DESC');
    return maps.map((e) => Vampire.fromMap(e)).toList();
  }

  Future<int> updateVampire(Vampire vampire) async {
    final db = await database;
    return await db.update(
      'vampires',
      vampire.toMap(),
      where: 'id = ?',
      whereArgs: [vampire.id],
    );
  }

  Future<int> deleteVampire(int id) async {
    final db = await database;
    return await db.delete('vampires', where: 'id = ?', whereArgs: [id]);
  }

  // --- Métodos auxiliares para carregar relacionamentos ---
  Future<List<Memory>> getMemories(int vampireId) async {
    final db = await database;
    final maps = await db.query('memories', where: 'vampireId = ?', whereArgs: [vampireId]);
    return maps.map((e) => Memory.fromMap(e)).toList();
  }

  Future<List<Experience>> getExperiences(int memoryId) async {
    final db = await database;
    final maps = await db.query('experiences', where: 'memoryId = ?', whereArgs: [memoryId], orderBy: 'orderIndex');
    return maps.map((e) => Experience.fromMap(e)).toList();
  }

  Future<List<Skill>> getSkills(int vampireId) async {
    final db = await database;
    final maps = await db.query('skills', where: 'vampireId = ?', whereArgs: [vampireId]);
    return maps.map((e) => Skill.fromMap(e)).toList();
  }

  Future<List<Resource>> getResources(int vampireId) async {
    final db = await database;
    final maps = await db.query('resources', where: 'vampireId = ?', whereArgs: [vampireId]);
    return maps.map((e) => Resource.fromMap(e)).toList();
  }

  Future<List<Character>> getCharacters(int vampireId) async {
    final db = await database;
    final maps = await db.query('characters', where: 'vampireId = ?', whereArgs: [vampireId]);
    return maps.map((e) => Character.fromMap(e)).toList();
  }

  Future<List<Mark>> getMarks(int vampireId) async {
    final db = await database;
    final maps = await db.query('marks', where: 'vampireId = ?', whereArgs: [vampireId]);
    return maps.map((e) => Mark.fromMap(e)).toList();
  }

  Future<List<JournalEntry>> getJournalEntries(int vampireId) async {
    final db = await database;
    final maps = await db.query('journal_entries', where: 'vampireId = ?', whereArgs: [vampireId], orderBy: 'createdAt');
    return maps.map((e) => JournalEntry.fromMap(e)).toList();
  }

  Future<List<PromptVisit>> getPromptVisits(int vampireId) async {
    final db = await database;
    final maps = await db.query('prompt_visits', where: 'vampireId = ?', whereArgs: [vampireId]);
    return maps.map((e) => PromptVisit.fromMap(e)).toList();
  }

  // --- Inserções genéricas ---
  Future<int> insert(String table, Map<String, dynamic> data) async {
    final db = await database;
    return await db.insert(table, data);
  }

  Future<int> update(String table, Map<String, dynamic> data, String where, List<Object?> whereArgs) async {
    final db = await database;
    return await db.update(table, data, where: where, whereArgs: whereArgs);
  }

  Future<int> delete(String table, String where, List<Object?> whereArgs) async {
    final db = await database;
    return await db.delete(table, where: where, whereArgs: whereArgs);
  }
}