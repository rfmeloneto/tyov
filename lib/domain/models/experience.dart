/// Uma Experience é uma única sentença evocativa que descreve a resolução de um Prompt.
/// Regra: Deve ser escrita em primeira pessoa. É a distilação de um evento.
class Experience {
  int? id;  // REMOVIDO 'final'
  final int memoryId;
  String content;
  int orderIndex;
  DateTime createdAt;

  Experience({
    this.id,
    required this.memoryId,
    required this.content,
    required this.orderIndex,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() => {
    'id': id,
    'memoryId': memoryId,
    'content': content,
    'orderIndex': orderIndex,
    'createdAt': createdAt.toIso8601String(),
  };

  factory Experience.fromMap(Map<String, dynamic> map) => Experience(
    id: map['id'] as int?,
    memoryId: map['memoryId'] as int,
    content: map['content'] as String,
    orderIndex: map['orderIndex'] as int,
    createdAt: DateTime.parse(map['createdAt'] as String),
  );
}
