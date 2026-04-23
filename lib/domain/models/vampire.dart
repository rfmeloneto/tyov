import 'package:thousand_year_vampire/domain/models/memory.dart';
import 'package:thousand_year_vampire/domain/models/skill.dart';
import 'package:thousand_year_vampire/domain/models/resource.dart';
import 'package:thousand_year_vampire/domain/models/character.dart';
import 'package:thousand_year_vampire/domain/models/mark.dart';

/// Representa o vampiro jogador.
/// No TYOV, o vampiro é definido por 5 traços: Memories, Skills, Resources,
/// Characters e Marks. O jogo acaba quando não há como checkar/perder Skill ou Resource.
class Vampire {
  int? id;
  String name;
  String? currentName; // Nome atual, pode mudar ao longo do tempo
  String originStory; // Primeira Experience da primeira Memory
  int currentPrompt;
  bool isGameOver;
  DateTime createdAt;
  DateTime updatedAt;

  // Relacionamentos (não persistidos diretamente na tabela vampire)
  List<Memory> memories;
  List<Skill> skills;
  List<Resource> resources;
  List<Character> characters;
  List<Mark> marks;

  Vampire({
    this.id,
    required this.name,
    this.currentName,
    required this.originStory,
    this.currentPrompt = 1,
    this.isGameOver = false,
    required this.createdAt,
    required this.updatedAt,
    this.memories = const [],
    this.skills = const [],
    this.resources = const [],
    this.characters = const [],
    this.marks = const [],
  });

  Map<String, dynamic> toMap() => {
    'id': id,
    'name': name,
    'currentName': currentName ?? name,
    'originStory': originStory,
    'currentPrompt': currentPrompt,
    'isGameOver': isGameOver ? 1 : 0,
    'createdAt': createdAt.toIso8601String(),
    'updatedAt': updatedAt.toIso8601String(),
  };

  factory Vampire.fromMap(Map<String, dynamic> map) => Vampire(
    id: map['id'] as int?,
    name: map['name'] as String,
    currentName: map['currentName'] as String?,
    originStory: map['originStory'] as String,
    currentPrompt: map['currentPrompt'] as int,
    isGameOver: map['isGameOver'] == 1,
    createdAt: DateTime.parse(map['createdAt'] as String),
    updatedAt: DateTime.parse(map['updatedAt'] as String),
  );
}