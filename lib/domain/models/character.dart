import 'package:thousand_year_vampire/domain/enums/character_type.dart';

/// Characters são pessoas com quem o vampiro tem relacionamento.
/// Mortais morrem de velhice a cada 4-5 prompts (regra narrativa).
/// Imortais persistem e geralmente são hostis.
class Character {
  int? id;
  final int vampireId;
  String name;
  String description;
  CharacterType type;
  bool isDead; // Riscado (morto ou destruído)
  DateTime createdAt;

  Character({
    this.id,
    required this.vampireId,
    required this.name,
    required this.description,
    required this.type,
    this.isDead = false,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() => {
    'id': id,
    'vampireId': vampireId,
    'name': name,
    'description': description,
    'type': type.index,
    'isDead': isDead ? 1 : 0,
    'createdAt': createdAt.toIso8601String(),
  };

  factory Character.fromMap(Map<String, dynamic> map) => Character(
    id: map['id'] as int?,
    vampireId: map['vampireId'] as int,
    name: map['name'] as String,
    description: map['description'] as String,
    type: CharacterType.values[map['type'] as int],
    isDead: map['isDead'] == 1,
    createdAt: DateTime.parse(map['createdAt'] as String),
  );
}