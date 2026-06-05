/// Marks são indicações visíveis do estado de vampiro do personagem.
/// São permanentes e afetam como o vampiro interage com o mundo.
class Mark {
  int? id;  // REMOVIDO 'final'
  final int vampireId;
  String description;
  DateTime createdAt;

  Mark({
    this.id,
    required this.vampireId,
    required this.description,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() => {
    'id': id,
    'vampireId': vampireId,
    'description': description,
    'createdAt': createdAt.toIso8601String(),
  };

  factory Mark.fromMap(Map<String, dynamic> map) => Mark(
    id: map['id'] as int?,
    vampireId: map['vampireId'] as int,
    description: map['description'] as String,
    createdAt: DateTime.parse(map['createdAt'] as String),
  );
}
