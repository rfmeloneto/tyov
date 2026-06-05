import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:thousand_year_vampire/presentation/providers/game_provider.dart';
import 'package:thousand_year_vampire/presentation/screens/memories_screen.dart';
import 'package:thousand_year_vampire/presentation/screens/traits_screen.dart';
import 'package:thousand_year_vampire/presentation/screens/prompt_screen.dart';
import 'package:thousand_year_vampire/presentation/screens/journal_screen.dart';

class GameScreen extends StatelessWidget {
  const GameScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Consumer<GameProvider>(
          builder: (context, provider, _) {
            final name = provider.currentVampire?.currentName ?? 'Vampiro';
            return Text(name);
          },
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.menu_book),
            tooltip: 'Memorias',
            onPressed: () => Navigator.push(
              context, MaterialPageRoute(builder: (_) => const MemoriesScreen()),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.psychology),
            tooltip: 'Tracos',
            onPressed: () => Navigator.push(
              context, MaterialPageRoute(builder: (_) => const TraitsScreen()),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.book),
            tooltip: 'Diario',
            onPressed: () => Navigator.push(
              context, MaterialPageRoute(builder: (_) => const JournalScreen()),
            ),
          ),
        ],
      ),
      body: Consumer<GameProvider>(
        builder: (context, provider, _) {
          final vampire = provider.currentVampire;
          if (vampire == null) return const Center(child: CircularProgressIndicator());

          // Verificar fim de jogo por regras e mostrar alerta
          if (provider.isGameOverByRules && !vampire.isGameOver) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              _showGameOverDialog(context, provider, 'Sem Skills nem Resources - seu vampiro sucumbiu ao tempo');
            });
          }

          return Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      children: [
                        _buildStatRow('Memorias Ativas', '${provider.activeMemories.length}/5'),
                        _buildStatRow('Diario', '${provider.diaryMemories.length}/4'),
                        _buildStatRow('Skills', '${provider.availableSkills.length} (${provider.uncheckedSkills.length} unchecked)'),
                        _buildStatRow('Resources', '${provider.availableResources.length}'),
                        _buildStatRow('Mortais Vivos', '${provider.livingMortals.length}'),
                        _buildStatRow('Imortais', '${provider.livingImmortals.length}'),
                        _buildStatRow('Marks', '${vampire.marks.length}'),
                        const Divider(),
                        _buildStatRow('Prompt Atual', '#${vampire.currentPrompt}', highlight: true),
                        if (vampire.isGameOver) ...[
                          const SizedBox(height: 8),
                          Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: const Color(0xFF8B0000).withOpacity(0.2),
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: const Text(
                              'A JORNADA TERMINOU',
                              style: TextStyle(
                                color: Color(0xFFB71C1C),
                                fontWeight: FontWeight.bold,
                                letterSpacing: 2,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
                const Spacer(),
                if (vampire.isGameOver)
                  _buildGameOver(context)
                else
                  _buildRollSection(context, provider),
                const Spacer(),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildStatRow(String label, String value, {bool highlight = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Color(0xFF9E9E9E))),
          Text(
            value,
            style: TextStyle(
              fontWeight: highlight ? FontWeight.bold : FontWeight.normal,
              color: highlight ? const Color(0xFFB71C1C) : const Color(0xFFE0E0E0),
              fontSize: highlight ? 18 : 14,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRollSection(BuildContext context, GameProvider provider) {
    return Column(
      children: [
        if (provider.lastRoll != null)
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              border: Border.all(color: const Color(0xFF3C3C3C)),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              children: [
                Text(
                  'd10: ${provider.lastRoll!.d10}  -  d6: ${provider.lastRoll!.d6}',
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
                const SizedBox(height: 4),
                Text(
                  'Movimento: ${provider.lastRoll!.move > 0 ? '+' : ''}${provider.lastRoll!.move}',
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    color: provider.lastRoll!.move < 0 ? Colors.orange : const Color(0xFFE0E0E0),
                  ),
                ),
              ],
            ),
          ),
        const SizedBox(height: 24),
        ElevatedButton.icon(
          onPressed: () async {
            final result = await provider.rollAndMove();
            if (result['gameOver'] == true) {
              final reason = result['reason'] as String?;
              if (context.mounted) {
                _showGameOverDialog(context, provider, reason ?? 'A jornada chegou ao fim');
              }
            } else {
              if (context.mounted) {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => PromptScreen(
                      promptNumber: result['promptNumber'] as int,
                      entry: result['entry'],
                    ),
                  ),
                );
              }
            }
          },
          icon: const Icon(Icons.casino),
          label: const Text('ROLAR DADOS', style: TextStyle(letterSpacing: 2, color: Colors.white)),
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF8B0000),
            padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 32),
            
          ),
        ),
        const SizedBox(height: 12),
        Text(
          'd10 - d6 = movimento',
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ],
    );
  }

  Widget _buildGameOver(BuildContext context) {
    return Column(
      children: [
        const Icon(Icons.dark_mode, size: 64, color: Color(0xFF8B0000)),
        const SizedBox(height: 16),
        Text(
          'A Jornada Terminou',
          style: Theme.of(context).textTheme.headlineLarge,
        ),
        const SizedBox(height: 8),
        Text(
          'Seu vampiro encontrou seu fim inevitavel.\nExporte sua cronica no Diario.',
          style: Theme.of(context).textTheme.bodyMedium,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 24),
        ElevatedButton.icon(
          onPressed: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const JournalScreen()),
          ),
          icon: const Icon(Icons.book),
          label: const Text('VER DIARIO'),
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF2C2C2C),
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
          ),
        ),
      ],
    );
  }

  void _showGameOverDialog(BuildContext context, GameProvider provider, String reason) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF1E1E1E),
        title: const Text('Fim de Jogo', textAlign: TextAlign.center),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.dark_mode, size: 48, color: Color(0xFF8B0000)),
            const SizedBox(height: 16),
            Text(reason, textAlign: TextAlign.center),
            const SizedBox(height: 16),
            const Text(
              'Sua cronica chegou ao fim. Voce pode exportar seu diario para preservar a historia.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 12, color: Color(0xFF9E9E9E)),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('FECHAR'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(ctx);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const JournalScreen()),
              );
            },
            style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF8B0000)),
            child: const Text('EXPORTAR DIARIO', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}
