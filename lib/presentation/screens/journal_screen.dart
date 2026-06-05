import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:thousand_year_vampire/presentation/providers/game_provider.dart';

/// Tela de Diário com funcionalidade de exportação.
/// Permite visualizar todo o histórico de prompts e exportar como TXT.
class JournalScreen extends StatefulWidget {
  const JournalScreen({super.key});

  @override
  State<JournalScreen> createState() => _JournalScreenState();
}

class _JournalScreenState extends State<JournalScreen> {
  String? _exportedText;
  bool _isExporting = false;

  Future<void> _exportJournal() async {
    setState(() => _isExporting = true);
    try {
      final provider = context.read<GameProvider>();
      final text = await provider.exportJournal();
      setState(() => _exportedText = text);

      // Copiar para clipboard
      await Clipboard.setData(ClipboardData(text: text));

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Diario copiado para a area de transferencia!')),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Erro ao exportar: $e')),
        );
      }
    } finally {
      setState(() => _isExporting = false);
    }
  }

  Future<void> _shareJournal() async {
    if (_exportedText == null) {
      await _exportJournal();
    }
    if (_exportedText != null) {
      await Share.share(_exportedText!, subject: 'Thousand Year Old Vampire - Cronica');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Diario'),
        actions: [
          IconButton(
            icon: const Icon(Icons.copy),
            tooltip: 'Copiar para clipboard',
            onPressed: _isExporting ? null : _exportJournal,
          ),
          IconButton(
            icon: const Icon(Icons.share),
            tooltip: 'Compartilhar',
            onPressed: _isExporting ? null : _shareJournal,
          ),
        ],
      ),
      body: Consumer<GameProvider>(
        builder: (context, provider, _) {
          if (!provider.hasActiveGame) {
            return const Center(child: Text('Nenhum jogo ativo.'));
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Botão de exportação principal
                ElevatedButton.icon(
                  onPressed: _isExporting ? null : _exportJournal,
                  icon: _isExporting 
                    ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2))
                    : const Icon(Icons.download),
                  label: Text(_isExporting ? 'Exportando...' : 'Exportar Cronica', style: const TextStyle(color: Colors.white)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF8B0000),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                ),
                const SizedBox(height: 24),

                // Preview do texto exportado
                if (_exportedText != null) ...[
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: const Color(0xFF1E1E1E),
                      border: Border.all(color: const Color(0xFF3C3C3C)),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: SelectableText(
                      _exportedText!,
                      style: const TextStyle(
                        fontFamily: 'monospace',
                        fontSize: 12,
                        height: 1.5,
                        color: Color(0xFFCCCCCC),
                      ),
                    ),
                  ),
                ],

                const SizedBox(height: 24),

                // Informações do vampiro
                _buildInfoCard(context, provider),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildInfoCard(BuildContext context, GameProvider provider) {
    final vampire = provider.currentVampire;
    if (vampire == null) return const SizedBox.shrink();

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Resumo da Cronica', style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 12),
            _buildInfoRow('Nome', vampire.name),
            _buildInfoRow('Nome Atual', vampire.currentName ?? vampire.name),
            _buildInfoRow('Prompt Atual', '#${vampire.currentPrompt}'),
            _buildInfoRow('Memorias Ativas', '${provider.activeMemories.length}/5'),
            _buildInfoRow('Skills Disponiveis', '${provider.availableSkills.length}'),
            _buildInfoRow('Resources Disponiveis', '${provider.availableResources.length}'),
            _buildInfoRow('Mortais Vivos', '${provider.livingMortals.length}'),
            _buildInfoRow('Imortais', '${provider.livingImmortals.length}'),
            _buildInfoRow('Marks', '${vampire.marks.length}'),
            if (vampire.isGameOver) ...[
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFF8B0000).withOpacity(0.2),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.dark_mode, color: Color(0xFFB71C1C)),
                    SizedBox(width: 8),
                    Text('A jornada deste vampiro chegou ao fim.', 
                      style: TextStyle(color: Color(0xFFB71C1C), fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Color(0xFF9E9E9E))),
          Text(value, style: const TextStyle(fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }
}
