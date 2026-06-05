import 'package:flutter/foundation.dart';
import 'package:thousand_year_vampire/core/constants/game_constants.dart';
import 'package:thousand_year_vampire/core/utils/dice_roller.dart';
import 'package:thousand_year_vampire/data/repositories/game_repository.dart';
import 'package:thousand_year_vampire/domain/models/vampire.dart';
import 'package:thousand_year_vampire/domain/models/memory.dart';
import 'package:thousand_year_vampire/domain/models/experience.dart';
import 'package:thousand_year_vampire/domain/models/skill.dart';
import 'package:thousand_year_vampire/domain/models/resource.dart';
import 'package:thousand_year_vampire/domain/models/character.dart';
import 'package:thousand_year_vampire/domain/models/mark.dart';
import 'package:thousand_year_vampire/domain/models/journal_entry.dart';
import 'package:thousand_year_vampire/domain/models/prompt_visit.dart';
import 'package:thousand_year_vampire/domain/enums/character_type.dart';

/// Provider central que gerencia o estado do jogo.
/// Implementa a logica de regras do TYOV:
/// - Rolagem d10-d6 e navegacao de prompts
/// - Limite de 5 Memories ativas com 3 Experiences cada
/// - Diario com ate 4 Memories
/// - Substitucao de Skills/Resources quando nao disponiveis
/// - FIM DE JOGO AUTOMATICO quando nao ha Skills nem Resources disponiveis
class GameProvider extends ChangeNotifier {
  final GameRepository _repository = GameRepository();

  Vampire? _currentVampire;
  List<PromptVisit> _promptVisits = [];
  DiceResult? _lastRoll;

  Vampire? get currentVampire => _currentVampire;
  DiceResult? get lastRoll => _lastRoll;
  bool get hasActiveGame => _currentVampire != null;

  List<Memory> get activeMemories => _currentVampire?.memories
      .where((m) => !m.isInDiary && !m.isForgotten)
      .toList() ?? [];

  List<Memory> get diaryMemories => _currentVampire?.memories
      .where((m) => m.isInDiary && !m.isForgotten)
      .toList() ?? [];

  List<Skill> get availableSkills => _currentVampire?.skills
      .where((s) => !s.isLost)
      .toList() ?? [];

  List<Skill> get uncheckedSkills => _currentVampire?.skills
      .where((s) => !s.isLost && !s.isChecked)
      .toList() ?? [];

  List<Resource> get availableResources => _currentVampire?.resources
      .where((r) => !r.isLost)
      .toList() ?? [];

  List<Character> get livingMortals => _currentVampire?.characters
      .where((c) => c.type == CharacterType.mortal && !c.isDead)
      .toList() ?? [];

  List<Character> get livingImmortals => _currentVampire?.characters
      .where((c) => c.type == CharacterType.immortal && !c.isDead)
      .toList() ?? [];

  /// Verifica se o jogo deve terminar automaticamente.
  /// Regra TYOV: Se nao houver Skills unchecked E nao houver Resources disponiveis,
  /// o vampiro nao consegue mais sobreviver - FIM DE JOGO.
  bool get isGameOverByRules {
    if (_currentVampire == null) return false;
    if (_currentVampire!.isGameOver) return true;
    final hasUncheckedSkills = uncheckedSkills.isNotEmpty;
    final hasResources = availableResources.isNotEmpty;
    return !hasUncheckedSkills && !hasResources;
  }

  /// Inicia um novo jogo criando o vampiro e seus tracos iniciais.
  Future<void> createNewGame({
    required String name,
    required String originStory,
    required List<String> initialSkills,
    required List<String> initialResources,
    required List<Map<String, dynamic>> initialCharacters,
    required String markDescription,
    required List<Map<String, dynamic>> initialMemories,
  }) async {
    final now = DateTime.now();
    final vampire = Vampire(
      name: name,
      currentName: name,
      originStory: originStory,
      createdAt: now,
      updatedAt: now,
    );

    final vampireId = await _repository.saveVampire(vampire);
    vampire.id = vampireId;

    for (var skillName in initialSkills) {
      final skill = Skill(vampireId: vampireId, name: skillName, createdAt: now);
      final id = await _repository.addSkill(skill);
      skill.id = id;
      vampire.skills.add(skill);
    }

    for (var resName in initialResources) {
      final res = Resource(vampireId: vampireId, name: resName, createdAt: now);
      final id = await _repository.addResource(res);
      res.id = id;
      vampire.resources.add(res);
    }

    for (var charData in initialCharacters) {
      final char = Character(
        vampireId: vampireId,
        name: charData['name'],
        description: charData['description'],
        type: charData['type'] as CharacterType,
        createdAt: now,
      );
      final id = await _repository.addCharacter(char);
      char.id = id;
      vampire.characters.add(char);
    }

    final mark = Mark(vampireId: vampireId, description: markDescription, createdAt: now);
    final markId = await _repository.addMark(mark);
    mark.id = markId;
    vampire.marks.add(mark);

    for (var i = 0; i < initialMemories.length; i++) {
      final memData = initialMemories[i];
      final memory = Memory(
        vampireId: vampireId,
        title: memData['title'],
        slotIndex: i,
        createdAt: now,
      );
      final memId = await _repository.addMemory(memory);
      memory.id = memId;

      final expList = memData['experiences'] as List<String>;
      for (var j = 0; j < expList.length; j++) {
        final exp = Experience(memoryId: memId, content: expList[j], orderIndex: j, createdAt: now);
        final expId = await _repository.addExperience(exp);
        exp.id = expId;
        memory.experiences.add(exp);
      }
      vampire.memories.add(memory);
    }

    _currentVampire = vampire;
    _promptVisits = [];
    notifyListeners();
  }

  Future<void> loadGame(int vampireId) async {
    _currentVampire = await _repository.loadVampire(vampireId);
    if (_currentVampire != null) {
      _promptVisits = await _repository.getPromptVisits(vampireId);
    }
    notifyListeners();
  }

  Future<Map<String, dynamic>> rollAndMove() async {
    if (_currentVampire == null || _currentVampire!.isGameOver) {
      return {'gameOver': true, 'reason': 'Jogo ja encerrado'};
    }

    if (isGameOverByRules) {
      await endGame();
      return {'gameOver': true, 'reason': 'Sem Skills nem Resources - seu vampiro sucumbiu ao tempo'};
    }

    _lastRoll = DiceRoller.roll();
    int move = _lastRoll!.move;
    int current = _currentVampire!.currentPrompt;
    int nextPrompt = current + move;

    if (nextPrompt < 1) nextPrompt = 1;
    if (nextPrompt > GameConstants.maxPromptNumber) {
      nextPrompt = GameConstants.maxPromptNumber;
    }

    final visited = _promptVisits
        .where((v) => v.promptNumber == nextPrompt)
        .map((v) => v.entryLetter)
        .toList();

    var entry = GameConstants.getNextEntry(nextPrompt, visited);

    while (entry == null && nextPrompt <= GameConstants.maxPromptNumber) {
      nextPrompt++;
      if (nextPrompt > GameConstants.maxPromptNumber) break;
      final nextVisited = _promptVisits
          .where((v) => v.promptNumber == nextPrompt)
          .map((v) => v.entryLetter)
          .toList();
      entry = GameConstants.getNextEntry(nextPrompt, nextVisited);
    }

    _currentVampire!.currentPrompt = nextPrompt;
    _currentVampire!.updatedAt = DateTime.now();
    await _repository.updateVampire(_currentVampire!);

    final isEnding = GameConstants.isEndingPrompt(nextPrompt);
    if (isEnding && entry != null) {
      await endGame();
    }

    notifyListeners();
    return {
      'promptNumber': nextPrompt,
      'entry': entry,
      'roll': _lastRoll,
      'gameOver': isEnding || entry == null,
      'reason': isEnding ? 'Voce alcancou seu destino final' : null,
    };
  }

  Future<void> recordPromptVisit(String entryLetter) async {
    if (_currentVampire == null) return;

    final visit = PromptVisit(
      vampireId: _currentVampire!.id!,
      promptNumber: _currentVampire!.currentPrompt,
      entryLetter: entryLetter,
      createdAt: DateTime.now(),
    );

    final id = await _repository.addPromptVisit(visit);
    visit.id = id;
    _promptVisits.add(visit);

    if (isGameOverByRules) {
      await endGame();
    }

    notifyListeners();
  }

  Future<void> addExperience(String content, {int? memoryId, String? newMemoryTitle}) async {
    if (_currentVampire == null) return;

    Memory targetMemory;

    if (memoryId != null) {
      targetMemory = _currentVampire!.memories.firstWhere((m) => m.id == memoryId);
    } else {
      final available = activeMemories.where((m) => m.experiences.length < GameConstants.maxExperiencesPerMemory).toList();

      if (available.isNotEmpty) {
        targetMemory = available.first;
      } else {
        final usedSlots = activeMemories.map((m) => m.slotIndex).toSet();
        int? freeSlot;
        for (int i = 0; i < GameConstants.maxMemories; i++) {
          if (!usedSlots.contains(i)) {
            freeSlot = i;
            break;
          }
        }

        if (freeSlot != null) {
          targetMemory = Memory(
            vampireId: _currentVampire!.id!,
            title: newMemoryTitle ?? 'Nova Memoria',
            slotIndex: freeSlot,
            createdAt: DateTime.now(),
          );
          final id = await _repository.addMemory(targetMemory);
          targetMemory.id = id;
          _currentVampire!.memories.add(targetMemory);
        } else {
          throw MemoryFullException('Todas as Memories estao cheias. Escolha uma para esquecer ou mover para o Diario.');
        }
      }
    }

    final exp = Experience(
      memoryId: targetMemory.id!,
      content: content,
      orderIndex: targetMemory.experiences.length,
      createdAt: DateTime.now(),
    );

    final expId = await _repository.addExperience(exp);
    exp.id = expId;
    targetMemory.experiences.add(exp);

    _currentVampire!.updatedAt = DateTime.now();
    await _repository.updateVampire(_currentVampire!);
    notifyListeners();
  }

  Future<void> moveToDiary(int memoryId) async {
    final memory = _currentVampire?.memories.firstWhere((m) => m.id == memoryId);
    if (memory == null) return;

    if (diaryMemories.length >= GameConstants.maxDiaryMemories) {
      throw Exception('O Diario so comporta ${GameConstants.maxDiaryMemories} Memories.');
    }

    memory.isInDiary = true;
    await _repository.updateMemory(memory);
    notifyListeners();
  }

  Future<void> forgetMemory(int memoryId) async {
    final memory = _currentVampire?.memories.firstWhere((m) => m.id == memoryId);
    if (memory == null) return;

    memory.isForgotten = true;
    await _repository.updateMemory(memory);
    notifyListeners();
  }

  Future<void> addSkill(String name) async {
    if (_currentVampire == null) return;
    final skill = Skill(vampireId: _currentVampire!.id!, name: name, createdAt: DateTime.now());
    final id = await _repository.addSkill(skill);
    skill.id = id;
    _currentVampire!.skills.add(skill);
    notifyListeners();
  }

  Future<void> checkSkill(int skillId) async {
    final skill = _currentVampire?.skills.firstWhere((s) => s.id == skillId);
    if (skill == null) return;
    skill.isChecked = true;
    await _repository.updateSkill(skill);
    if (isGameOverByRules) {
      await endGame();
    }
    notifyListeners();
  }

  Future<void> loseSkill(int skillId) async {
    final skill = _currentVampire?.skills.firstWhere((s) => s.id == skillId);
    if (skill == null) return;
    skill.isLost = true;
    await _repository.updateSkill(skill);
    if (isGameOverByRules) {
      await endGame();
    }
    notifyListeners();
  }

  Future<void> addResource(String name, {bool isStationary = false}) async {
    if (_currentVampire == null) return;
    final res = Resource(
      vampireId: _currentVampire!.id!,
      name: name,
      isStationary: isStationary,
      createdAt: DateTime.now(),
    );
    final id = await _repository.addResource(res);
    res.id = id;
    _currentVampire!.resources.add(res);
    notifyListeners();
  }

  Future<void> loseResource(int resourceId) async {
    final res = _currentVampire?.resources.firstWhere((r) => r.id == resourceId);
    if (res == null) return;
    res.isLost = true;
    await _repository.updateResource(res);
    if (isGameOverByRules) {
      await endGame();
    }
    notifyListeners();
  }

  Future<void> addCharacter(String name, String description, CharacterType type) async {
    if (_currentVampire == null) return;
    final char = Character(
      vampireId: _currentVampire!.id!,
      name: name,
      description: description,
      type: type,
      createdAt: DateTime.now(),
    );
    final id = await _repository.addCharacter(char);
    char.id = id;
    _currentVampire!.characters.add(char);
    notifyListeners();
  }

  Future<void> killCharacter(int characterId) async {
    final char = _currentVampire?.characters.firstWhere((c) => c.id == characterId);
    if (char == null) return;
    char.isDead = true;
    await _repository.updateCharacter(char);
    notifyListeners();
  }

  Future<void> addMark(String description) async {
    if (_currentVampire == null) return;
    final mark = Mark(vampireId: _currentVampire!.id!, description: description, createdAt: DateTime.now());
    final id = await _repository.addMark(mark);
    mark.id = id;
    _currentVampire!.marks.add(mark);
    notifyListeners();
  }

  Future<void> saveJournalEntry(int promptNumber, String entryText, String experienceText) async {
    if (_currentVampire == null) return;
    final entry = JournalEntry(
      vampireId: _currentVampire!.id!,
      promptNumber: promptNumber,
      entryText: entryText,
      experienceText: experienceText,
      createdAt: DateTime.now(),
    );
    await _repository.addJournalEntry(entry);
  }

  Future<void> endGame() async {
    if (_currentVampire == null) return;
    _currentVampire!.isGameOver = true;
    _currentVampire!.updatedAt = DateTime.now();
    await _repository.updateVampire(_currentVampire!);
    notifyListeners();
  }

  /// Exporta o diario completo como string formatada.
  Future<String> exportJournal() async {
    if (_currentVampire == null) return '';

    final entries = await _repository.getJournalEntries(_currentVampire!.id!);
    final buffer = StringBuffer();

    buffer.writeln('=' * 60);
    buffer.writeln('THOUSAND YEAR OLD VAMPIRE - CRONICA');
    buffer.writeln('Vampiro: ${_currentVampire!.name}');
    buffer.writeln('Nome Atual: ${_currentVampire!.currentName ?? _currentVampire!.name}');
    buffer.writeln('Data: ${DateTime.now().toIso8601String()}');
    buffer.writeln('=' * 60);
    buffer.writeln();

    buffer.writeln('--- MEMORIAS ---');
    for (final mem in _currentVampire!.memories.where((m) => !m.isForgotten)) {
      buffer.writeln();
      final label = mem.isInDiary ? 'DIARIO' : 'ATIVA';
      buffer.writeln('[$label] ${mem.title}');
      if (mem.isStarred) buffer.writeln('  * MEMORIA FIXADA');
      for (final exp in mem.experiences) {
        buffer.writeln('  - ${exp.content}');
      }
    }

    buffer.writeln();
    buffer.writeln('=' * 60);
    buffer.writeln('--- DIARIO DO JOGADOR ---');
    buffer.writeln();

    for (final entry in entries) {
      buffer.writeln('Prompt #${entry.promptNumber}');
      buffer.writeln('Experience: ${entry.experienceText}');
      if (entry.entryText.isNotEmpty) {
        buffer.writeln();
        buffer.writeln(entry.entryText);
      }
      buffer.writeln('-' * 40);
      buffer.writeln();
    }

    buffer.writeln('=' * 60);
    buffer.writeln('--- TRACOS FINAIS ---');
    buffer.writeln('Skills: ${availableSkills.map((s) => s.name).join(", ")}');
    buffer.writeln('Resources: ${availableResources.map((r) => r.name).join(", ")}');
    buffer.writeln('Characters: ${_currentVampire!.characters.where((c) => !c.isDead).map((c) => c.name).join(", ")}');
    buffer.writeln('Marks: ${_currentVampire!.marks.map((m) => m.description).join(", ")}');
    buffer.writeln('=' * 60);

    return buffer.toString();
  }
}

class MemoryFullException implements Exception {
  final String message;
  MemoryFullException(this.message);
  @override
  String toString() => message;
}
