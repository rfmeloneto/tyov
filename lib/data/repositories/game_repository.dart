// import 'package:thousand_year_vampire/data/database/database_helper.dart';
// import 'package:thousand_year_vampire/domain/models/vampire.dart';
// import 'package:thousand_year_vampire/domain/models/memory.dart';
// import 'package:thousand_year_vampire/domain/models/experience.dart';
// import 'package:thousand_year_vampire/domain/models/skill.dart';
// import 'package:thousand_year_vampire/domain/models/resource.dart';
// import 'package:thousand_year_vampire/domain/models/character.dart';
// import 'package:thousand_year_vampire/domain/models/mark.dart';
// import 'package:thousand_year_vampire/domain/models/journal_entry.dart';
// import 'package:thousand_year_vampire/domain/models/prompt_visit.dart';

// /// Repositório que abstrai o acesso ao banco de dados.
// /// Centraliza a lógica de persistência e carregamento do estado do jogo.
// class GameRepository {
//   final DatabaseHelper _db = DatabaseHelper.instance;

//   /// Salva um vampiro completo (incluindo relacionamentos).
//   Future<int> saveVampire(Vampire vampire) async {
//     final id = await _db.createVampire(vampire);
//     return id;
//   }

//   /// Carrega um vampiro com todos os seus traços.
//   Future<Vampire?> loadVampire(int id) async {
//     final vampire = await _db.getVampire(id);
//     if (vampire == null) return null;

//     vampire.memories = await _db.getMemories(id);
//     for (var mem in vampire.memories) {
//       mem.experiences = await _db.getExperiences(mem.id!);
//     }
//     vampire.skills = await _db.getSkills(id);
//     vampire.resources = await _db.getResources(id);
//     vampire.characters = await _db.getCharacters(id);
//     vampire.marks = await _db.getMarks(id);

//     return vampire;
//   }

//   Future<void> updateVampire(Vampire vampire) async {
//     await _db.updateVampire(vampire);
//   }

//   Future<List<Vampire>> getAllGames() async {
//     return await _db.getAllVampires();
//   }

//   Future<void> deleteGame(int id) async {
//     await _db.deleteVampire(id);
//   }

//   // --- Helpers para manipulação de traços durante o jogo ---
//   Future<int> addMemory(Memory memory) async => await _db.insert('memories', memory.toMap());
//   Future<int> addExperience(Experience exp) async => await _db.insert('experiences', exp.toMap());
//   Future<int> addSkill(Skill skill) async => await _db.insert('skills', skill.toMap());
//   Future<int> addResource(Resource resource) async => await _db.insert('resources', resource.toMap());
//   Future<int> addCharacter(Character character) async => await _db.insert('characters', character.toMap());
//   Future<int> addMark(Mark mark) async => await _db.insert('marks', mark.toMap());
//   Future<int> addJournalEntry(JournalEntry entry) async => await _db.insert('journal_entries', entry.toMap());
//   Future<int> addPromptVisit(PromptVisit visit) async => await _db.insert('prompt_visits', visit.toMap());

//   Future<void> updateMemory(Memory memory) async => 
//     await _db.update('memories', memory.toMap(), 'id = ?', [memory.id]);
//   Future<void> updateSkill(Skill skill) async => 
//     await _db.update('skills', skill.toMap(), 'id = ?', [skill.id]);
//   Future<void> updateResource(Resource resource) async => 
//     await _db.update('resources', resource.toMap(), 'id = ?', [resource.id]);
//   Future<void> updateCharacter(Character character) async => 
//     await _db.update('characters', character.toMap(), 'id = ?', [character.id]);
// }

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
/// Centraliza a lógica de persistência e carregamento do estado do jogo.
class GameRepository {
  final DatabaseHelper _db = DatabaseHelper.instance;

  // ------------------------------------------------------------------ //
  //  Vampiro                                                             //
  // ------------------------------------------------------------------ //

  /// Persiste um vampiro novo e retorna o id gerado.
  Future<int> saveVampire(Vampire vampire) async {
    return await _db.createVampire(vampire);
  }

  /// Carrega um vampiro com todos os seus relacionamentos.
  Future<Vampire?> loadVampire(int id) async {
    final vampire = await _db.getVampire(id);
    if (vampire == null) return null;

    vampire.memories = await _db.getMemories(id);
    for (final mem in vampire.memories) {
      mem.experiences = await _db.getExperiences(mem.id!);
    }
    vampire.skills       = await _db.getSkills(id);
    vampire.resources    = await _db.getResources(id);
    vampire.characters   = await _db.getCharacters(id);
    vampire.marks        = await _db.getMarks(id);
    // vampire.journalEntries = await _db.getJournalEntries(id); // 👈 faltava
    // vampire.promptVisits   = await _db.getPromptVisits(id);   // 👈 faltava

    return vampire;
  }

  Future<void> updateVampire(Vampire vampire) async {
    await _db.updateVampire(vampire);
  }

Future<List<PromptVisit>> getPromptVisits(int vampireId) async {
  return await _db.getPromptVisits(vampireId);
}

  Future<List<Vampire>> getAllGames() async {
    return await _db.getAllVampires();
  }

  Future<void> deleteGame(int id) async {
    await _db.deleteVampire(id); // CASCADE apaga todos os filhos
  }

  // ------------------------------------------------------------------ //
  //  Inserções                                                           //
  // ------------------------------------------------------------------ //

  Future<int> addMemory(Memory memory) async =>
      await _db.insert('memories', memory.toMap());

  Future<int> addExperience(Experience exp) async =>
      await _db.insert('experiences', exp.toMap());

  Future<int> addSkill(Skill skill) async =>
      await _db.insert('skills', skill.toMap());

  Future<int> addResource(Resource resource) async =>
      await _db.insert('resources', resource.toMap());

  Future<int> addCharacter(Character character) async =>
      await _db.insert('characters', character.toMap());

  Future<int> addMark(Mark mark) async =>
      await _db.insert('marks', mark.toMap());

  Future<int> addJournalEntry(JournalEntry entry) async =>
      await _db.insert('journal_entries', entry.toMap());

  Future<int> addPromptVisit(PromptVisit visit) async =>
      await _db.insert('prompt_visits', visit.toMap());

  // ------------------------------------------------------------------ //
  //  Atualizações                                                        //
  // ------------------------------------------------------------------ //

  Future<void> updateMemory(Memory memory) async =>
      await _db.update('memories', memory.toMap(), 'id = ?', [memory.id]);

  /// 👈 Faltava — necessário ao editar o texto de uma experiência.
  Future<void> updateExperience(Experience exp) async =>
      await _db.update('experiences', exp.toMap(), 'id = ?', [exp.id]);

  Future<void> updateSkill(Skill skill) async =>
      await _db.update('skills', skill.toMap(), 'id = ?', [skill.id]);

  Future<void> updateResource(Resource resource) async =>
      await _db.update('resources', resource.toMap(), 'id = ?', [resource.id]);

  Future<void> updateCharacter(Character character) async =>
      await _db.update('characters', character.toMap(), 'id = ?', [character.id]);

  /// 👈 Faltava — marcas podem ter descrição editada.
  Future<void> updateMark(Mark mark) async =>
      await _db.update('marks', mark.toMap(), 'id = ?', [mark.id]);

  /// 👈 Faltava — entradas de diário podem ser corrigidas.
  Future<void> updateJournalEntry(JournalEntry entry) async =>
      await _db.update('journal_entries', entry.toMap(), 'id = ?', [entry.id]);

  // ------------------------------------------------------------------ //
  //  Remoções granulares                                                 //
  // ------------------------------------------------------------------ //

  /// Remove uma memória e suas experiências (CASCADE no banco).
  Future<void> deleteMemory(int memoryId) async =>
      await _db.delete('memories', 'id = ?', [memoryId]);

  /// 👈 Faltava — remove só uma experiência dentro de uma memória.
  Future<void> deleteExperience(int experienceId) async =>
      await _db.delete('experiences', 'id = ?', [experienceId]);

  Future<void> deleteSkill(int skillId) async =>
      await _db.delete('skills', 'id = ?', [skillId]);

  Future<void> deleteResource(int resourceId) async =>
      await _db.delete('resources', 'id = ?', [resourceId]);

  Future<void> deleteCharacter(int characterId) async =>
      await _db.delete('characters', 'id = ?', [characterId]);

  /// 👈 Faltava — marcas podem ser removidas.
  Future<void> deleteMark(int markId) async =>
      await _db.delete('marks', 'id = ?', [markId]);

  // journal_entries e prompt_visits são imutáveis por design do jogo,
  // portanto não expõem delete granular — apenas somem com o vampiro.
}