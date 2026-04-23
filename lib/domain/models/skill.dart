/// Skills descrevem capacidades do vampiro.
/// Regra: Podem ser checked (usadas) ou unchecked. Se não houver unchecked Skills
/// disponíveis quando instruído a checkar, perde-se um Resource.
class Skill {
  int? id;
  final int vampireId;
  String name;
  bool isChecked; // Checkmark no record sheet
  bool isLost; // Riscada/perdida
  DateTime createdAt;

  Skill({
    this.id,
    required this.vampireId,
    required this.name,
    this.isChecked = false,
    this.isLost = false,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() => {
    'id': id,
    'vampireId': vampireId,
    'name': name,
    'isChecked': isChecked ? 1 : 0,
    'isLost': isLost ? 1 : 0,
    'createdAt': createdAt.toIso8601String(),
  };

  factory Skill.fromMap(Map<String, dynamic> map) => Skill(
    id: map['id'] as int?,
    vampireId: map['vampireId'] as int,
    name: map['name'] as String,
    isChecked: map['isChecked'] == 1,
    isLost: map['isLost'] == 1,
    createdAt: DateTime.parse(map['createdAt'] as String),
  );
}