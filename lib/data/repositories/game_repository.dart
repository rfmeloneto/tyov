import 'package:thousand_year_vampire/data/database/database_helper.dart';
import 'package:thousand_year_vampire/domain/models/vampire.dart';
import 'package:thousand_year_vampire/domain/models/memory.dart';
import 'package:thousand_year_vampire/domain/models/experience.dart';
import 'package:thousand_year_vampire/domain/models/skill.dart';
import 'package:thousand_year_vampire/domain/models/resource.dart';
import 'package:thousand_year_vampire/domain/models/character.dart';
import 'package:thousand_year_vampire/domain/models/mark.dart';
import 'package:thousand_year_vampire/domain/models/journal_entry.dart';
import 'package:thousand_year_vampire/domain/models/prompt_visit.dart';

/// Repositório que abstrai o acesso ao banco de dados.
class GameRepository {
  final DatabaseHelper _db = DatabaseHelper.instance;

  Future<int> saveVampire(Vampire vampire) async {
    return await _db.createVampire(vampire);
  }

  Future<Vampire?> loadVampire(int id) async {
    final vampire = await _db.getVampire(id);
    if (vampire == null) return null;
    vampire.memories = await _db.getMemories(id);
    for (var mem in vampire.memories) {
      mem.experiences = await _db.getExperiences(mem.id!);
    }
    vampire.skills = await _db.getSkills(id);
    vampire.resources = await _db.getResources(id);
    vampire.characters = await _db.getCharacters(id);
    vampire.marks = await _db.getMarks(id);
    return vampire;
  }

  Future<void> updateVampire(Vampire vampire) async {
    await _db.updateVampire(vampire);
  }

  Future<List<Vampire>> getAllGames() async {
    return await _db.getAllVampires();
  }

  Future<void> deleteGame(int id) async {
    await _db.deleteVampire(id);
  }

  Future<List<PromptVisit>> getPromptVisits(int vampireId) async {
    return await _db.getPromptVisits(vampireId);
  }

  Future<int> addMemory(Memory memory) async => await _db.insert('memories', memory.toMap());
  Future<int> addExperience(Experience exp) async => await _db.insert('experiences', exp.toMap());
  Future<int> addSkill(Skill skill) async => await _db.insert('skills', skill.toMap());
  Future<int> addResource(Resource resource) async => await _db.insert('resources', resource.toMap());
  Future<int> addCharacter(Character character) async => await _db.insert('characters', character.toMap());
  Future<int> addMark(Mark mark) async => await _db.insert('marks', mark.toMap());
  Future<int> addJournalEntry(JournalEntry entry) async => await _db.insert('journal_entries', entry.toMap());
  Future<int> addPromptVisit(PromptVisit visit) async => await _db.insert('prompt_visits', visit.toMap());

  Future<void> updateMemory(Memory memory) async => await _db.updateTable('memories', memory.toMap(), 'id = ?', [memory.id]);
  Future<void> updateSkill(Skill skill) async => await _db.updateTable('skills', skill.toMap(), 'id = ?', [skill.id]);
  Future<void> updateResource(Resource resource) async => await _db.updateTable('resources', resource.toMap(), 'id = ?', [resource.id]);
  Future<void> updateCharacter(Character character) async => await _db.updateTable('characters', character.toMap(), 'id = ?', [character.id]);


  Future<List<JournalEntry>> getJournalEntries(int vampireId) async {
    return await _db.getJournalEntries(vampireId);
  }

}