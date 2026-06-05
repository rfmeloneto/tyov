import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:thousand_year_vampire/core/constants/game_constants.dart';
import 'package:thousand_year_vampire/domain/enums/character_type.dart';
import 'package:thousand_year_vampire/presentation/providers/game_provider.dart';

class PromptScreen extends StatefulWidget {
  final int promptNumber;
  final PromptEntry? entry;

  const PromptScreen({
    super.key,
    required this.promptNumber,
    required this.entry,
  });

  @override
  State<PromptScreen> createState() => _PromptScreenState();
}

class _PromptScreenState extends State<PromptScreen> {
  final _experienceCtrl = TextEditingController();
  final _journalCtrl = TextEditingController();
  bool _isSaving = false;

  @override
  void dispose() {
    _experienceCtrl.dispose();
    _journalCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final entry = widget.entry;
    final isEnding = GameConstants.isEndingPrompt(widget.promptNumber);

    return Scaffold(
      appBar: AppBar(
        title: Text('Prompt ${widget.promptNumber}${entry?.letter ?? ''}'),
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: const Color(0xFF1E1E1E),
                      border: Border.all(color: const Color(0xFF3C3C3C)),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      entry?.text ?? 'Prompt nao encontrado.',
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(height: 1.7),
                    ),
                  ),
                  if (isEnding) ...[
                    const SizedBox(height: 16),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: const Color(0xFF8B0000).withOpacity(0.2),
                        borderRadius: BorderRadius.circular(4),
                        border: Border.all(color: const Color(0xFFB71C1C)),
                      ),
                      child: const Row(
                        children: [
                          Icon(Icons.warning, color: Color(0xFFB71C1C)),
                          SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              'Este eh um Prompt de FIM DE JOGO. Responda-o e sua cronica sera encerrada.',
                              style: TextStyle(color: Color(0xFFB71C1C)),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                  const SizedBox(height: 24),
                  Text('SUA EXPERIENCIA', style: Theme.of(context).textTheme.bodyMedium?.copyWith(letterSpacing: 2)),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _experienceCtrl,
                    maxLines: 3,
                    decoration: const InputDecoration(
                      hintText: 'Escreva uma unica sentenca evocativa em primeira pessoa...',
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text('DIARIO (OPCIONAL)', style: Theme.of(context).textTheme.bodyMedium?.copyWith(letterSpacing: 2)),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _journalCtrl,
                    maxLines: 5,
                    decoration: const InputDecoration(
                      hintText: 'Expanda sua resposta em um paragrafo...',
                    ),
                  ),
                ],
              ),
            ),
          ),
          _buildActionPanel(context),
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _isSaving ? null : _saveAndContinue,
                style: ElevatedButton.styleFrom(
                  backgroundColor: isEnding ? const Color(0xFFB71C1C) : const Color(0xFF8B0000),
                  padding: const EdgeInsets.symmetric(vertical: 18),
                ),
                child: _isSaving
                    ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2))
                    : Text(isEnding ? 'REGISTRAR E ENCERRAR' : 'REGISTRAR E CONTINUAR', style: const TextStyle(letterSpacing: 2, color: Colors.white)),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionPanel(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      decoration: const BoxDecoration(
        color: Color(0xFF1A1A1A),
        border: Border(top: BorderSide(color: Color(0xFF2C2C2C))),
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            _actionChip(Icons.add_circle, 'Skill', () => _showAddSkillDialog(context)),
            _actionChip(Icons.add_circle, 'Resource', () => _showAddResourceDialog(context)),
            _actionChip(Icons.person_add, 'Mortal', () => _showAddCharacterDialog(context, true)),
            _actionChip(Icons.person_add, 'Imortal', () => _showAddCharacterDialog(context, false)),
            _actionChip(Icons.check_circle, 'Check Skill', () => _showCheckSkillDialog(context)),
            _actionChip(Icons.remove_circle, 'Perder Res.', () => _showLoseResourceDialog(context)),
            _actionChip(Icons.book, 'Diario', () => _showMoveToDiaryDialog(context)),
          ],
        ),
      ),
    );
  }

  Widget _actionChip(IconData icon, String label, VoidCallback onTap) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: ActionChip(
        avatar: Icon(icon, size: 18, color: const Color(0xFF9E9E9E)),
        label: Text(label, style: const TextStyle(fontSize: 12)),
        backgroundColor: const Color(0xFF2C2C2C),
        side: const BorderSide(color: Color(0xFF3C3C3C)),
        onPressed: onTap,
      ),
    );
  }

  Future<void> _saveAndContinue() async {
    if (_experienceCtrl.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Voce deve escrever uma Experience.')),
      );
      return;
    }

    setState(() => _isSaving = true);

    try {
      final provider = context.read<GameProvider>();

      await provider.addExperience(_experienceCtrl.text.trim());

      if (_journalCtrl.text.trim().isNotEmpty) {
        await provider.saveJournalEntry(
          widget.promptNumber,
          _journalCtrl.text.trim(),
          _experienceCtrl.text.trim(),
        );
      }

      if (widget.entry != null) {
        await provider.recordPromptVisit(widget.entry!.letter);
      }

      if (mounted) {
        Navigator.pop(context);
      }
    } on MemoryFullException catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.toString()), backgroundColor: Colors.orange[900]),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Erro: $e')),
      );
    } finally {
      setState(() => _isSaving = false);
    }
  }

  void _showAddSkillDialog(BuildContext context) {
    final ctrl = TextEditingController();
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF1E1E1E),
        title: const Text('Nova Skill'),
        content: TextField(controller: ctrl, decoration: const InputDecoration(hintText: 'Nome da Skill')),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('CANCELAR')),
          TextButton(
            onPressed: () {
              if (ctrl.text.isNotEmpty) {
                context.read<GameProvider>().addSkill(ctrl.text);
                Navigator.pop(ctx);
              }
            },
            child: const Text('CRIAR'),
          ),
        ],
      ),
    );
  }

  void _showAddResourceDialog(BuildContext context) {
    final ctrl = TextEditingController();
    bool isStationary = false;
    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setState) => AlertDialog(
          backgroundColor: const Color(0xFF1E1E1E),
          title: const Text('Novo Resource'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(controller: ctrl, decoration: const InputDecoration(hintText: 'Nome do Resource')),
              CheckboxListTile(
                title: const Text('Estacionario', style: TextStyle(fontSize: 14)),
                value: isStationary,
                onChanged: (v) => setState(() => isStationary = v ?? false),
              ),
            ],
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('CANCELAR')),
            TextButton(
              onPressed: () {
                if (ctrl.text.isNotEmpty) {
                  context.read<GameProvider>().addResource(ctrl.text, isStationary: isStationary);
                  Navigator.pop(ctx);
                }
              },
              child: const Text('CRIAR'),
            ),
          ],
        ),
      ),
    );
  }

  void _showAddCharacterDialog(BuildContext context, bool isMortal) {
    final nameCtrl = TextEditingController();
    final descCtrl = TextEditingController();
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF1E1E1E),
        title: Text(isMortal ? 'Novo Mortal' : 'Novo Imortal'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: nameCtrl, decoration: const InputDecoration(hintText: 'Nome')),
            const SizedBox(height: 8),
            TextField(controller: descCtrl, decoration: const InputDecoration(hintText: 'Descricao')),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('CANCELAR')),
          TextButton(
            onPressed: () {
              if (nameCtrl.text.isNotEmpty) {
                context.read<GameProvider>().addCharacter(
                  nameCtrl.text,
                  descCtrl.text,
                  isMortal ? CharacterType.mortal : CharacterType.immortal,
                );
                Navigator.pop(ctx);
              }
            },
            child: const Text('CRIAR'),
          ),
        ],
      ),
    );
  }

  void _showCheckSkillDialog(BuildContext context) {
    final provider = context.read<GameProvider>();
    final skills = provider.availableSkills.where((s) => !s.isChecked).toList();

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF1E1E1E),
        title: const Text('Checkar Skill'),
        content: SizedBox(
          width: double.maxFinite,
          child: ListView.builder(
            shrinkWrap: true,
            itemCount: skills.length,
            itemBuilder: (_, i) => ListTile(
              title: Text(skills[i].name),
              onTap: () {
                provider.checkSkill(skills[i].id!);
                Navigator.pop(ctx);
              },
            ),
          ),
        ),
      ),
    );
  }

  void _showLoseResourceDialog(BuildContext context) {
    final provider = context.read<GameProvider>();
    final resources = provider.availableResources.toList();

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF1E1E1E),
        title: const Text('Perder Resource'),
        content: SizedBox(
          width: double.maxFinite,
          child: ListView.builder(
            shrinkWrap: true,
            itemCount: resources.length,
            itemBuilder: (_, i) => ListTile(
              title: Text(resources[i].name),
              onTap: () {
                provider.loseResource(resources[i].id!);
                Navigator.pop(ctx);
              },
            ),
          ),
        ),
      ),
    );
  }

  void _showMoveToDiaryDialog(BuildContext context) {
    final provider = context.read<GameProvider>();
    final memories = provider.activeMemories.toList();

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF1E1E1E),
        title: const Text('Mover para Diario'),
        content: SizedBox(
          width: double.maxFinite,
          child: ListView.builder(
            shrinkWrap: true,
            itemCount: memories.length,
            itemBuilder: (_, i) => ListTile(
              title: Text(memories[i].title),
              subtitle: Text('${memories[i].experiences.length} experiencias'),
              onTap: () {
                provider.moveToDiary(memories[i].id!);
                Navigator.pop(ctx);
              },
            ),
          ),
        ),
      ),
    );
  }
}
