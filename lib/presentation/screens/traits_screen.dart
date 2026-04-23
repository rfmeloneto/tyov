import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:thousand_year_vampire/presentation/providers/game_provider.dart';

/// Tela consolidada de Skills, Resources, Characters e Marks.
class TraitsScreen extends StatelessWidget {
  const TraitsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Traços'),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Skills'),
              Tab(text: 'Resources'),
              Tab(text: 'Characters'),
              Tab(text: 'Marks'),
            ],
          ),
        ),
        body: Consumer<GameProvider>(
          builder: (context, provider, _) {
            return TabBarView(
              children: [
                _buildSkillList(provider),
                _buildResourceList(provider),
                _buildCharacterList(provider),
                _buildMarkList(provider),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildSkillList(GameProvider provider) {
    final skills = provider.currentVampire?.skills ?? [];
    return ListView.builder(
      itemCount: skills.length,
      itemBuilder: (_, i) {
        final s = skills[i];
        return ListTile(
          leading: Icon(
            s.isChecked ? Icons.check_box : Icons.check_box_outline_blank,
            color: s.isChecked ? const Color(0xFFB71C1C) : Colors.grey,
          ),
          title: Text(
            s.name,
            style: TextStyle(
              decoration: s.isLost ? TextDecoration.lineThrough : null,
              color: s.isLost ? Colors.grey : null,
            ),
          ),
          trailing: s.isLost ? null : IconButton(
            icon: const Icon(Icons.check, size: 20),
            onPressed: () => provider.checkSkill(s.id!),
          ),
        );
      },
    );
  }

  Widget _buildResourceList(GameProvider provider) {
    final resources = provider.currentVampire?.resources ?? [];
    return ListView.builder(
      itemCount: resources.length,
      itemBuilder: (_, i) {
        final r = resources[i];
        return ListTile(
          leading: Icon(
            r.isStationary ? Icons.location_on : Icons.backpack,
            size: 20,
            color: r.isLost ? Colors.grey : const Color(0xFF9E9E9E),
          ),
          title: Text(
            r.name,
            style: TextStyle(
              decoration: r.isLost ? TextDecoration.lineThrough : null,
              color: r.isLost ? Colors.grey : null,
            ),
          ),
          trailing: r.isLost ? null : IconButton(
            icon: const Icon(Icons.remove_circle_outline, size: 20),
            onPressed: () => provider.loseResource(r.id!),
          ),
        );
      },
    );
  }

  Widget _buildCharacterList(GameProvider provider) {
    final chars = provider.currentVampire?.characters ?? [];
    return ListView.builder(
      itemCount: chars.length,
      itemBuilder: (_, i) {
        final c = chars[i];
        return ListTile(
          leading: CircleAvatar(
            backgroundColor: c.type.index == 0 ? Colors.blueGrey : const Color(0xFF8B0000),
            radius: 14,
            child: Text(c.type.index == 0 ? 'M' : 'I', style: const TextStyle(fontSize: 10)),
          ),
          title: Text(
            c.name,
            style: TextStyle(
              decoration: c.isDead ? TextDecoration.lineThrough : null,
              color: c.isDead ? Colors.grey : null,
            ),
          ),
          subtitle: Text(c.description, maxLines: 2, overflow: TextOverflow.ellipsis),
          trailing: c.isDead ? null : IconButton(
            icon: const Icon(Icons.close, size: 20),
            onPressed: () => provider.killCharacter(c.id!),
          ),
        );
      },
    );
  }

  Widget _buildMarkList(GameProvider provider) {
    final marks = provider.currentVampire?.marks ?? [];
    return ListView.builder(
      itemCount: marks.length,
      itemBuilder: (_, i) {
        final m = marks[i];
        return ListTile(
          leading: const Icon(Icons.local_offer, color: Color(0xFFB71C1C)),
          title: Text(m.description),
        );
      },
    );
  }
}