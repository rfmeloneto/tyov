import 'package:thousand_year_vampire/domain/models/experience.dart';

/// Memories são o núcleo da identidade do vampiro.
/// Regra do jogo: Máximo de 5 Memories ativas. Cada Memory comporta até 3 Experiences.
/// O Diário armazena até 4 Memories adicionais (físicas, podem ser perdidas).
class Memory {
  int? id;
  final int vampireId;
  String title; // Tema que une as Experiences
  int slotIndex; // 0-4 para as 5 memórias ativas
  bool isInDiary; // Se true, está no Diário (até 4 slots)
  bool isStarred; // Se true, memória permanentemente fixada (Prompt 33b)
  bool isForgotten; // Se true, foi riscada para dar lugar a nova
  DateTime createdAt;
  
  List<Experience> experiences;

  Memory({
    this.id,
    required this.vampireId,
    required this.title,
    required this.slotIndex,
    this.isInDiary = false,
    this.isStarred = false,
    this.isForgotten = false,
    required this.createdAt,
    this.experiences = const [],
  });

  Map<String, dynamic> toMap() => {
    'id': id,
    'vampireId': vampireId,
    'title': title,
    'slotIndex': slotIndex,
    'isInDiary': isInDiary ? 1 : 0,
    'isStarred': isStarred ? 1 : 0,
    'isForgotten': isForgotten ? 1 : 0,
    'createdAt': createdAt.toIso8601String(),
  };

  factory Memory.fromMap(Map<String, dynamic> map) => Memory(
    id: map['id'] as int?,
    vampireId: map['vampireId'] as int,
    title: map['title'] as String,
    slotIndex: map['slotIndex'] as int,
    isInDiary: map['isInDiary'] == 1,
    isStarred: map['isStarred'] == 1,
    isForgotten: map['isForgotten'] == 1,
    createdAt: DateTime.parse(map['createdAt'] as String),
  );
}