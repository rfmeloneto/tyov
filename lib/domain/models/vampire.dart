import 'package:thousand_year_vampire/domain/models/memory.dart';
import 'package:thousand_year_vampire/domain/models/skill.dart';
import 'package:thousand_year_vampire/domain/models/resource.dart';
import 'package:thousand_year_vampire/domain/models/character.dart';
import 'package:thousand_year_vampire/domain/models/mark.dart';

class Vampire {
  int? id;
  String name;
  String? currentName;
  String originStory;
  int currentPrompt;
  bool isGameOver;
  DateTime createdAt;
  DateTime updatedAt;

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
    List<Memory>? memories,
    List<Skill>? skills,
    List<Resource>? resources,
    List<Character>? characters,
    List<Mark>? marks,
  })  : memories = memories ?? [],
        skills = skills ?? [],
        resources = resources ?? [],
        characters = characters ?? [],
        marks = marks ?? [];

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
