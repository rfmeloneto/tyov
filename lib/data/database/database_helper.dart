import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:thousand_year_vampire/domain/models/vampire.dart';
import 'package:thousand_year_vampire/domain/models/memory.dart';
import 'package:thousand_year_vampire/domain/models/experience.dart';
import 'package:thousand_year_vampire/domain/models/skill.dart';
import 'package:thousand_year_vampire/domain/models/resource.dart';
import 'package:thousand_year_vampire/domain/models/character.dart';
import 'package:thousand_year_vampire/domain/models/mark.dart';
import 'package:thousand_year_vampire/domain/models/journal_entry.dart';
import 'package:thousand_year_vampire/domain/models/prompt_visit.dart';

/// Helper de persistencia usando SharedPreferences + JSON.
/// Totalmente compativel com Flutter Web, iOS, Android e Desktop.
/// Mantem a mesma API do DatabaseHelper original para nao quebrar o restante do codigo.
class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static SharedPreferences? _prefs;
  static bool _initialized = false;

  // Contadores de ID auto-incremento
  int _nextVampireId = 1;
  int _nextMemoryId = 1;
  int _nextExperienceId = 1;
  int _nextSkillId = 1;
  int _nextResourceId = 1;
  int _nextCharacterId = 1;
  int _nextMarkId = 1;
  int _nextJournalEntryId = 1;
  int _nextPromptVisitId = 1;

  DatabaseHelper._init();

  Future<void> _ensureInitialized() async {
    if (_initialized) return;
    _prefs = await SharedPreferences.getInstance();
    _initialized = true;
    _loadCounters();
  }

  void _loadCounters() {
    _nextVampireId = _prefs?.getInt('_counter_vampire') ?? 1;
    _nextMemoryId = _prefs?.getInt('_counter_memory') ?? 1;
    _nextExperienceId = _prefs?.getInt('_counter_experience') ?? 1;
    _nextSkillId = _prefs?.getInt('_counter_skill') ?? 1;
    _nextResourceId = _prefs?.getInt('_counter_resource') ?? 1;
    _nextCharacterId = _prefs?.getInt('_counter_character') ?? 1;
    _nextMarkId = _prefs?.getInt('_counter_mark') ?? 1;
    _nextJournalEntryId = _prefs?.getInt('_counter_journal') ?? 1;
    _nextPromptVisitId = _prefs?.getInt('_counter_prompt_visit') ?? 1;
  }

  Future<void> _saveCounters() async {
    await _prefs?.setInt('_counter_vampire', _nextVampireId);
    await _prefs?.setInt('_counter_memory', _nextMemoryId);
    await _prefs?.setInt('_counter_experience', _nextExperienceId);
    await _prefs?.setInt('_counter_skill', _nextSkillId);
    await _prefs?.setInt('_counter_resource', _nextResourceId);
    await _prefs?.setInt('_counter_character', _nextCharacterId);
    await _prefs?.setInt('_counter_mark', _nextMarkId);
    await _prefs?.setInt('_counter_journal', _nextJournalEntryId);
    await _prefs?.setInt('_counter_prompt_visit', _nextPromptVisitId);
  }

  // --- Helpers JSON ---

  List<Map<String, dynamic>> _getList(String key) {
    final raw = _prefs?.getString(key);
    if (raw == null || raw.isEmpty) return [];
    try {
      final decoded = jsonDecode(raw) as List<dynamic>;
      return decoded.cast<Map<String, dynamic>>();
    } catch (_) {
      return [];
    }
  }

  Future<void> _setList(String key, List<Map<String, dynamic>> value) async {
    await _prefs?.setString(key, jsonEncode(value));
  }

  // ignore: unused_element
  String _keyFor(String table, int vampireId) => '${table}_$vampireId';
  String _keyAll(String table) => '${table}_all';

  // --- CRUD Vampires ---

  Future<int> createVampire(Vampire vampire) async {
    await _ensureInitialized();
    final id = _nextVampireId++;
    vampire.id = id;
    final all = _getList('vampires_all');
    all.add(vampire.toMap());
    await _setList('vampires_all', all);
    await _saveCounters();
    return id;
  }

  Future<Vampire?> getVampire(int id) async {
    await _ensureInitialized();
    final all = _getList('vampires_all');
    final map = all.cast<Map<String, dynamic>?>().firstWhere(
      (v) => v != null && v['id'] == id,
      orElse: () => null,
    );
    if (map == null) return null;
    return Vampire.fromMap(map);
  }

  Future<List<Vampire>> getAllVampires() async {
    await _ensureInitialized();
    final all = _getList('vampires_all');
    return all.map((e) => Vampire.fromMap(e)).toList()
      ..sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
  }

  Future<int> updateVampire(Vampire vampire) async {
    await _ensureInitialized();
    final all = _getList('vampires_all');
    final idx = all.indexWhere((v) => v['id'] == vampire.id);
    if (idx >= 0) {
      all[idx] = vampire.toMap();
      await _setList('vampires_all', all);
      return 1;
    }
    return 0;
  }

  Future<int> deleteVampire(int id) async {
    await _ensureInitialized();
    final all = _getList('vampires_all');
    all.removeWhere((v) => v['id'] == id);
    await _setList('vampires_all', all);
    // Limpar dados relacionados
    await _prefs?.remove(_keyAll('memories_$id'));
    await _prefs?.remove(_keyAll('experiences_$id'));
    await _prefs?.remove(_keyAll('skills_$id'));
    await _prefs?.remove(_keyAll('resources_$id'));
    await _prefs?.remove(_keyAll('characters_$id'));
    await _prefs?.remove(_keyAll('marks_$id'));
    await _prefs?.remove(_keyAll('journal_entries_$id'));
    await _prefs?.remove(_keyAll('prompt_visits_$id'));
    return 1;
  }

  // --- Relacionamentos ---

  Future<List<Memory>> getMemories(int vampireId) async {
    await _ensureInitialized();
    return _getList(_keyAll('memories_$vampireId')).map((e) => Memory.fromMap(e)).toList();
  }

  Future<List<Experience>> getExperiences(int memoryId) async {
    await _ensureInitialized();
    final all = _getList('experiences_all');
    return all.where((e) => e['memoryId'] == memoryId).map((e) => Experience.fromMap(e)).toList()
      ..sort((a, b) => a.orderIndex.compareTo(b.orderIndex));
  }

  Future<List<Skill>> getSkills(int vampireId) async {
    await _ensureInitialized();
    return _getList(_keyAll('skills_$vampireId')).map((e) => Skill.fromMap(e)).toList();
  }

  Future<List<Resource>> getResources(int vampireId) async {
    await _ensureInitialized();
    return _getList(_keyAll('resources_$vampireId')).map((e) => Resource.fromMap(e)).toList();
  }

  Future<List<Character>> getCharacters(int vampireId) async {
    await _ensureInitialized();
    return _getList(_keyAll('characters_$vampireId')).map((e) => Character.fromMap(e)).toList();
  }

  Future<List<Mark>> getMarks(int vampireId) async {
    await _ensureInitialized();
    return _getList(_keyAll('marks_$vampireId')).map((e) => Mark.fromMap(e)).toList();
  }

  Future<List<JournalEntry>> getJournalEntries(int vampireId) async {
    await _ensureInitialized();
    return _getList(_keyAll('journal_entries_$vampireId')).map((e) => JournalEntry.fromMap(e)).toList();
  }

  Future<List<PromptVisit>> getPromptVisits(int vampireId) async {
    await _ensureInitialized();
    return _getList(_keyAll('prompt_visits_$vampireId')).map((e) => PromptVisit.fromMap(e)).toList();
  }

  // --- Insercao generica ---

  Future<int> insert(String table, Map<String, dynamic> data) async {
    await _ensureInitialized();
    int id;
    switch (table) {
      case 'memories':
        id = _nextMemoryId++;
        break;
      case 'experiences':
        id = _nextExperienceId++;
        break;
      case 'skills':
        id = _nextSkillId++;
        break;
      case 'resources':
        id = _nextResourceId++;
        break;
      case 'characters':
        id = _nextCharacterId++;
        break;
      case 'marks':
        id = _nextMarkId++;
        break;
      case 'journal_entries':
        id = _nextJournalEntryId++;
        break;
      case 'prompt_visits':
        id = _nextPromptVisitId++;
        break;
      default:
        id = DateTime.now().millisecondsSinceEpoch;
    }
    data['id'] = id;

    if (table == 'experiences') {
      // Experiences sao globais, filtradas por memoryId depois
      final all = _getList('experiences_all');
      all.add(data);
      await _setList('experiences_all', all);
    } else {
      final vampireId = data['vampireId'] as int;
      final key = _keyAll('${table}_$vampireId');
      final all = _getList(key);
      all.add(data);
      await _setList(key, all);
    }
    await _saveCounters();
    return id;
  }

  Future<int> updateTable(String table, Map<String, dynamic> data, String where, List<Object?> whereArgs) async {
    await _ensureInitialized();
    final id = whereArgs.first as int;

    if (table == 'experiences') {
      final all = _getList('experiences_all');
      final idx = all.indexWhere((e) => e['id'] == id);
      if (idx >= 0) {
        all[idx] = data;
        await _setList('experiences_all', all);
        return 1;
      }
      return 0;
    }

    final vampireId = data['vampireId'] as int?;
    if (vampireId == null) return 0;
    final key = _keyAll('${table}_$vampireId');
    final all = _getList(key);
    final idx = all.indexWhere((e) => e['id'] == id);
    if (idx >= 0) {
      all[idx] = data;
      await _setList(key, all);
      return 1;
    }
    return 0;
  }

  Future<int> deleteFrom(String table, String where, List<Object?> whereArgs) async {
    await _ensureInitialized();
    // ignore: unused_local_variable
    final id = whereArgs.first as int;
    // Implementacao simplificada - nao usada no app atualmente
    return 0;
  }
}
