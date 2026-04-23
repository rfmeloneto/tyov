import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:thousand_year_vampire/domain/enums/character_type.dart';
import 'package:thousand_year_vampire/presentation/providers/game_provider.dart';
import 'package:thousand_year_vampire/presentation/screens/game_screen.dart';

/// Wizard de criação do vampiro conforme as regras do TYOV:
/// 1. Nome e história de origem (1ª Experience)
/// 2. 3 Mortais relacionados
/// 3. 3 Skills
/// 4. 3 Resources
/// 5. 1 Imortal (criador)
/// 6. 1 Mark
/// 7. 3 Experiences adicionais em Memories separadas (combinando traços)
class VampireCreationScreen extends StatefulWidget {
  const VampireCreationScreen({super.key});

  @override
  State<VampireCreationScreen> createState() => _VampireCreationScreenState();
}

class _VampireCreationScreenState extends State<VampireCreationScreen> {
  final _pageController = PageController();
  int _currentPage = 0;

  // Dados do formulário
  final _nameCtrl = TextEditingController();
  final _originCtrl = TextEditingController();
  final _markCtrl = TextEditingController();
  
  final List<TextEditingController> _skillCtrls = List.generate(3, (_) => TextEditingController());
  final List<TextEditingController> _resourceCtrls = List.generate(3, (_) => TextEditingController());
  final List<Map<String, TextEditingController>> _mortalCtrls = List.generate(
    3, (_) => {'name': TextEditingController(), 'desc': TextEditingController()},
  );
  final _immortalNameCtrl = TextEditingController();
  final _immortalDescCtrl = TextEditingController();

  @override
  void dispose() {
    _pageController.dispose();
    _nameCtrl.dispose();
    _originCtrl.dispose();
    _markCtrl.dispose();
    for (var c in _skillCtrls) c.dispose();
    for (var c in _resourceCtrls) c.dispose();
    for (var m in _mortalCtrls) {
      m['name']!.dispose();
      m['desc']!.dispose();
    }
    _immortalNameCtrl.dispose();
    _immortalDescCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('A Criação do Vampiro'),
      ),
      body: PageView(
        controller: _pageController,
        physics: const NeverScrollableScrollPhysics(),
        onPageChanged: (i) => setState(() => _currentPage = i),
        children: [
          _buildOriginPage(),
          _buildMortalsPage(),
          _buildTraitsPage(),
          _buildImmortalAndMarkPage(),
          _buildReviewPage(),
        ],
      ),
      bottomNavigationBar: _buildNavigation(),
    );
  }

  Widget _buildOriginPage() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Quem era você em vida?', style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: 24),
          TextField(
            controller: _nameCtrl,
            decoration: const InputDecoration(labelText: 'Nome do Vampiro'),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _originCtrl,
            maxLines: 4,
            decoration: const InputDecoration(
              labelText: 'História de Origem (1ª Experience)',
              hintText: 'Ex: Sou Henri, filho de Jon, nascido próximo ao Vale do Loire...',
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMortalsPage() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Ligações Mortais', style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: 8),
          Text('Crie pelo menos 3 mortais importantes para você.', style: Theme.of(context).textTheme.bodyMedium),
          const SizedBox(height: 24),
          ...List.generate(3, (i) => Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: Column(
              children: [
                TextField(
                  controller: _mortalCtrls[i]['name'],
                  decoration: InputDecoration(labelText: 'Mortal ${i+1} - Nome'),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: _mortalCtrls[i]['desc'],
                  decoration: const InputDecoration(labelText: 'Descrição'),
                ),
              ],
            ),
          )),
        ],
      ),
    );
  }

  Widget _buildTraitsPage() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Habilidades e Bens', style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: 24),
          Text('3 Skills', style: Theme.of(context).textTheme.bodyLarge),
          ...List.generate(3, (i) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: TextField(
              controller: _skillCtrls[i],
              decoration: InputDecoration(labelText: 'Skill ${i+1}'),
            ),
          )),
          const Divider(height: 40),
          Text('3 Resources', style: Theme.of(context).textTheme.bodyLarge),
          ...List.generate(3, (i) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: TextField(
              controller: _resourceCtrls[i],
              decoration: InputDecoration(labelText: 'Resource ${i+1}'),
            ),
          )),
        ],
      ),
    );
  }

  Widget _buildImmortalAndMarkPage() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('A Maldição', style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: 24),
          TextField(
            controller: _immortalNameCtrl,
            decoration: const InputDecoration(labelText: 'Nome do Imortal que o criou'),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _immortalDescCtrl,
            maxLines: 2,
            decoration: const InputDecoration(labelText: 'Descrição do Imortal'),
          ),
          const SizedBox(height: 32),
          TextField(
            controller: _markCtrl,
            maxLines: 3,
            decoration: const InputDecoration(
              labelText: 'Sua Mark (sinal visível do vampirismo)',
              hintText: 'Ex: Minha pele é gelada; Meus olhos são brancos...',
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildReviewPage() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text('Despertar', style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: 24),
          Text('Ao confirmar, sua existência como vampiro começa no Prompt 1.', style: Theme.of(context).textTheme.bodyLarge),
          const SizedBox(height: 32),
          ElevatedButton(
            onPressed: _submit,
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF8B0000),
              padding: const EdgeInsets.symmetric(vertical: 20),
            ),
            child: const Text('ACORDAR', style: TextStyle(letterSpacing: 3)),
          ),
        ],
      ),
    );
  }

  Widget _buildNavigation() {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            if (_currentPage > 0)
              TextButton(
                onPressed: () => _pageController.previousPage(
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeInOut,
                ),
                child: const Text('VOLTAR'),
              )
            else
              const SizedBox(width: 80),
            Text('${_currentPage + 1} / 5'),
            if (_currentPage < 4)
              TextButton(
                onPressed: () => _pageController.nextPage(
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeInOut,
                ),
                child: const Text('AVANÇAR'),
              )
            else
              const SizedBox(width: 80),
          ],
        ),
      ),
    );
  }

  Future<void> _submit() async {
    final provider = context.read<GameProvider>();
    
    // Montar dados
    final initialCharacters = [
      ..._mortalCtrls.map((m) => {
        'name': m['name']!.text,
        'description': m['desc']!.text,
        'type': CharacterType.mortal,
      }),
      {
        'name': _immortalNameCtrl.text,
        'description': _immortalDescCtrl.text,
        'type': CharacterType.immortal,
      },
    ];

    // Criar as 5 Memories iniciais:
    // 1 com originStory, 3 combinando traços, 1 sobre a transformação
    final initialMemories = [
      {
        'title': 'Origem',
        'experiences': [_originCtrl.text],
      },
      {
        'title': 'Primeiros Anos',
        'experiences': ['Combinei minhas Skills e Resources para sobreviver.'],
      },
      {
        'title': 'Conexões Mortais',
        'experiences': ['Meus mortais me ancoravam à humanidade.'],
      },
      {
        'title': 'A Queda',
        'experiences': ['Fui traído pelo mundo que conhecia.'],
      },
      {
        'title': 'Despertar',
        'experiences': ['A transformação me arrancou da mortalidade.'],
      },
    ];

    await provider.createNewGame(
      name: _nameCtrl.text,
      originStory: _originCtrl.text,
      initialSkills: _skillCtrls.map((c) => c.text).where((s) => s.isNotEmpty).toList(),
      initialResources: _resourceCtrls.map((c) => c.text).where((s) => s.isNotEmpty).toList(),
      initialCharacters: initialCharacters.cast<Map<String, dynamic>>(),
      markDescription: _markCtrl.text,
      initialMemories: initialMemories.cast<Map<String, dynamic>>(),
    );

    if (mounted) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const GameScreen()),
      );
    }
  }
}