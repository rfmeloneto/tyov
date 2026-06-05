import 'package:thousand_year_vampire/domain/models/experience.dart';

class Memory {
  int? id;
  final int vampireId;
  String title;
  int slotIndex;
  bool isInDiary;
  bool isStarred;
  bool isForgotten;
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
    List<Experience>? experiences,
  }) : experiences = experiences ?? [];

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
