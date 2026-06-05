import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:thousand_year_vampire/presentation/providers/game_provider.dart';

class MemoriesScreen extends StatelessWidget {
  const MemoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Memorias')),
      body: Consumer<GameProvider>(
        builder: (context, provider, _) {
          final active = provider.activeMemories;
          final diary = provider.diaryMemories;

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text('MEMORIAS ATIVAS', style: Theme.of(context).textTheme.bodyMedium?.copyWith(letterSpacing: 2)),
              const SizedBox(height: 12),
              if (active.isEmpty)
                const Text('Nenhuma memoria ativa.', style: TextStyle(color: Color(0xFF9E9E9E)))
              else
                ...active.map((m) => _MemoryCard(memory: m, isDiary: false)),
              const Divider(height: 40),
              Text('DIARIO', style: Theme.of(context).textTheme.bodyMedium?.copyWith(letterSpacing: 2)),
              const SizedBox(height: 12),
              if (diary.isEmpty)
                const Text('Nenhuma memoria no diario.', style: TextStyle(color: Color(0xFF9E9E9E)))
              else
                ...diary.map((m) => _MemoryCard(memory: m, isDiary: true)),
            ],
          );
        },
      ),
    );
  }
}

class _MemoryCard extends StatelessWidget {
  final dynamic memory;
  final bool isDiary;

  const _MemoryCard({required this.memory, required this.isDiary});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    memory.title,
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                ),
                if (memory.isStarred)
                  const Icon(Icons.star, color: Colors.amber, size: 18),
              ],
            ),
            const SizedBox(height: 8),
            ...memory.experiences.map<Widget>((exp) => Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Text(
                '- ${exp.content}',
                style: const TextStyle(height: 1.5, color: Color(0xFFCCCCCC)),
              ),
            )),
            if (!isDiary && memory.experiences.length >= 3)
              const Padding(
                padding: EdgeInsets.only(top: 8),
                child: Text('CHEIA', style: TextStyle(color: Colors.orange, fontSize: 12)),
              ),
          ],
        ),
      ),
    );
  }
}
