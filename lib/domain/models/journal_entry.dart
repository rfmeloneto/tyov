/// Representa uma entrada no diário/journal do jogador.
/// No modo Journaling, o jogador escreve parágrafos sobre cada Prompt.
/// Memories/Experiences têm precedência sobre o journal em caso de contradição.
class JournalEntry {
  int? id;  // REMOVIDO 'final'
  final int vampireId;
  int promptNumber;
  String entryText;
  String experienceText;
  DateTime createdAt;

  JournalEntry({
    this.id,
    required this.vampireId,
    required this.promptNumber,
    required this.entryText,
    required this.experienceText,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() => {
    'id': id,
    'vampireId': vampireId,
    'promptNumber': promptNumber,
    'entryText': entryText,
    'experienceText': experienceText,
    'createdAt': createdAt.toIso8601String(),
  };

  factory JournalEntry.fromMap(Map<String, dynamic> map) => JournalEntry(
    id: map['id'] as int?,
    vampireId: map['vampireId'] as int,
    promptNumber: map['promptNumber'] as int,
    entryText: map['entryText'] as String,
    experienceText: map['experienceText'] as String,
    createdAt: DateTime.parse(map['createdAt'] as String),
  );
}
