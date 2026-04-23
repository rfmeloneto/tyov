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
/// Implementa a lógica de regras do TYOV:
/// - Rolagem d10-d6 e navegação de prompts
/// - Limite de 5 Memories ativas com 3 Experiences cada
/// - Diário com até 4 Memories
/// - Substituição de Skills/Resources quando não disponíveis
class GameProvider extends ChangeNotifier {
  final GameRepository _repository = GameRepository();

  Vampire? _currentVampire;
  List<PromptVisit> _promptVisits = [];
  DiceResult? _lastRoll;

  Vampire? get currentVampire => _currentVampire;
  DiceResult? get lastRoll => _lastRoll;
  bool get hasActiveGame => _currentVampire != null;

  // Getters computados para facilitar a UI
  List<Memory> get activeMemories => _currentVampire?.memories
      .where((m) => !m.isInDiary && !m.isForgotten)
      .toList() ?? [];

  List<Memory> get diaryMemories => _currentVampire?.memories
      .where((m) => m.isInDiary && !m.isForgotten)
      .toList() ?? [];

  List<Skill> get availableSkills => _currentVampire?.skills
      .where((s) => !s.isLost)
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

  /// Inicia um novo jogo criando o vampiro e seus traços iniciais.
  Future<void> createNewGame({
    required String name,
    required String originStory,
    required List<String> initialSkills,
    required List<String> initialResources,
    required List<Map<String, dynamic>> initialCharacters, // {name, desc, type}
    required String markDescription,
    required List<Map<String, dynamic>> initialMemories, // {title, experiences: []}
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

    // Criar Skills iniciais
    for (var skillName in initialSkills) {
      final skill = Skill(vampireId: vampireId, name: skillName, createdAt: now);
      final id = await _repository.addSkill(skill);
      skill.id = id;
      vampire.skills.add(skill);
    }

    // Criar Resources iniciais
    for (var resName in initialResources) {
      final res = Resource(vampireId: vampireId, name: resName, createdAt: now);
      final id = await _repository.addResource(res);
      res.id = id;
      vampire.resources.add(res);
    }

    // Criar Characters iniciais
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

    // Criar Mark inicial
    final mark = Mark(vampireId: vampireId, description: markDescription, createdAt: now);
    final markId = await _repository.addMark(mark);
    mark.id = markId;
    vampire.marks.add(mark);

    // Criar Memories iniciais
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

  /// Carrega um jogo salvo.
  Future<void> loadGame(int vampireId) async {
    _currentVampire = await _repository.loadVampire(vampireId);
    if (_currentVampire != null) {
      _promptVisits = await _repository.getPromptVisits(vampireId);
    }
    notifyListeners();
  }

  /// Executa a rolagem de dados e move o vampiro pelo chart de prompts.
  /// Retorna o próximo prompt a ser resolvido.
  Future<Map<String, dynamic>> rollAndMove() async {
    if (_currentVampire == null || _currentVampire!.isGameOver) {
      return {'gameOver': true};
    }

    _lastRoll = DiceRoller.roll();
    int move = _lastRoll!.move;
    int current = _currentVampire!.currentPrompt;
    int nextPrompt = current + move;

    // Regra: Não pode voltar antes do Prompt 1
    if (nextPrompt < 1) nextPrompt = 1;
    // Regra: Se passar do 80, game over ou volta? No TYOV, os prompts 72-80 são endings.
    // Se o movimento ultrapassar 80, consideramos que caiu em ending.
    if (nextPrompt > GameConstants.maxPromptNumber) {
      nextPrompt = GameConstants.maxPromptNumber;
    }

    // Verificar entradas disponíveis para o prompt
    final visited = _promptVisits
        .where((v) => v.promptNumber == nextPrompt)
        .map((v) => v.entryLetter)
        .toList();

    var entry = GameConstants.getNextEntry(nextPrompt, visited);

    // Se todas as entradas foram usadas, avança para o próximo prompt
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

    notifyListeners();
    return {
      'promptNumber': nextPrompt,
      'entry': entry,
      'roll': _lastRoll,
      'gameOver': entry == null || _isEndingPrompt(nextPrompt),
    };
  }

  /// Registra a visita ao prompt atual após o jogador respondê-lo.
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
    
    notifyListeners();
  }

  /// Adiciona uma Experience ao jogo.
  /// Regra do TYOV: Se não houver slot de Memory disponível, o jogador DEVE
  /// esquecer uma Memory antiga (riscar) ou mover para o Diário.
  Future<void> addExperience(String content, {int? memoryId, String? newMemoryTitle}) async {
    if (_currentVampire == null) return;

    Memory targetMemory;
    
    if (memoryId != null) {
      targetMemory = _currentVampire!.memories.firstWhere((m) => m.id == memoryId);
    } else {
      // Tentar encontrar uma Memory ativa com espaço
      final available = activeMemories.where((m) => m.experiences.length < GameConstants.maxExperiencesPerMemory).toList();
      
      if (available.isNotEmpty) {
        targetMemory = available.first;
      } else {
        // Precisa criar nova Memory ou usar diário
        // Se há slot vazio (slotIndex não usado entre 0-4 e não esquecido)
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
            title: newMemoryTitle ?? 'Nova Memória',
            slotIndex: freeSlot,
            createdAt: DateTime.now(),
          );
          final id = await _repository.addMemory(targetMemory);
          targetMemory.id = id;
          _currentVampire!.memories.add(targetMemory);
        } else {
          // Sem espaço! O jogador precisa esquecer ou mover para diário.
          // Retornamos erro para a UI tratar.
          throw MemoryFullException('Todas as Memories estão cheias. Escolha uma para esquecer ou mover para o Diário.');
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

  /// Move uma Memory para o Diário.
  /// Regra: O Diário comporta até 4 Memories. Uma vez no Diário, não se pode
  /// adicionar mais Experiences a ela. Se o Diário for perdido, as Memories vão com ele.
  Future<void> moveToDiary(int memoryId) async {
    final memory = _currentVampire?.memories.firstWhere((m) => m.id == memoryId);
    if (memory == null) return;
    
    if (diaryMemories.length >= GameConstants.maxDiaryMemories) {
      throw Exception('O Diário só comporta ${GameConstants.maxDiaryMemories} Memories.');
    }

    memory.isInDiary = true;
    await _repository.updateMemory(memory);
    notifyListeners();
  }

  /// Esquece uma Memory (risca) para liberar slot.
  Future<void> forgetMemory(int memoryId) async {
    final memory = _currentVampire?.memories.firstWhere((m) => m.id == memoryId);
    if (memory == null) return;

    memory.isForgotten = true;
    await _repository.updateMemory(memory);
    notifyListeners();
  }

  // --- Métodos de manipulação de traços ---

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
    notifyListeners();
  }

  Future<void> loseSkill(int skillId) async {
    final skill = _currentVampire?.skills.firstWhere((s) => s.id == skillId);
    if (skill == null) return;
    skill.isLost = true;
    await _repository.updateSkill(skill);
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

  /// Verifica se é um prompt de fim de jogo (72-80a).
  bool _isEndingPrompt(int promptNumber) {
    return promptNumber >= 72;
  }

  /// Encerra o jogo (morte do vampiro ou final).
  Future<void> endGame() async {
    if (_currentVampire == null) return;
    _currentVampire!.isGameOver = true;
    _currentVampire!.updatedAt = DateTime.now();
    await _repository.updateVampire(_currentVampire!);
    notifyListeners();
  }
}

/// Exceção lançada quando não há espaço para novas Memories.
class MemoryFullException implements Exception {
  final String message;
  MemoryFullException(this.message);
  @override
  String toString() => message;
}