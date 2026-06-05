/// Rastreia quantas vezes o vampiro visitou cada entrada de um Prompt.
/// Isso permite implementar as entradas a, b, c (1ª, 2ª, 3ª vez).
class PromptVisit {
  int? id;  // REMOVIDO 'final'
  final int vampireId;
  final int promptNumber;
  final String entryLetter;
  DateTime createdAt;

  PromptVisit({
    this.id,
    required this.vampireId,
    required this.promptNumber,
    required this.entryLetter,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() => {
    'id': id,
    'vampireId': vampireId,
    'promptNumber': promptNumber,
    'entryLetter': entryLetter,
    'createdAt': createdAt.toIso8601String(),
  };

  factory PromptVisit.fromMap(Map<String, dynamic> map) => PromptVisit(
    id: map['id'] as int?,
    vampireId: map['vampireId'] as int,
    promptNumber: map['promptNumber'] as int,
    entryLetter: map['entryLetter'] as String,
    createdAt: DateTime.parse(map['createdAt'] as String),
  );
}
