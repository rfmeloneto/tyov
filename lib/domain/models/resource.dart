/// Resources são bens, estruturas ou itens valiosos.
/// Stationary Resources não podem ser transportados (castelos, cavernas).
/// Se não houver Resources para perder quando instruído, checka-se uma Skill.
class Resource {
  int? id;  // REMOVIDO 'final'
  final int vampireId;
  String name;
  bool isStationary;
  bool isLost;
  DateTime createdAt;

  Resource({
    this.id,
    required this.vampireId,
    required this.name,
    this.isStationary = false,
    this.isLost = false,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() => {
    'id': id,
    'vampireId': vampireId,
    'name': name,
    'isStationary': isStationary ? 1 : 0,
    'isLost': isLost ? 1 : 0,
    'createdAt': createdAt.toIso8601String(),
  };

  factory Resource.fromMap(Map<String, dynamic> map) => Resource(
    id: map['id'] as int?,
    vampireId: map['vampireId'] as int,
    name: map['name'] as String,
    isStationary: map['isStationary'] == 1,
    isLost: map['isLost'] == 1,
    createdAt: DateTime.parse(map['createdAt'] as String),
  );
}
