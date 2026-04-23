import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:thousand_year_vampire/presentation/providers/game_provider.dart';
import 'package:thousand_year_vampire/presentation/screens/vampire_creation_screen.dart';
import 'package:thousand_year_vampire/presentation/screens/game_screen.dart';

/// Tela inicial do aplicativo.
/// Design minimalista com foco em imersão. Fundo escuro, tipografia elegante.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF121212), Color(0xFF1A1A1A)],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Spacer(),
                Text(
                  'Thousand Year\nOld Vampire',
                  style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                    fontSize: 36,
                    letterSpacing: 1.2,
                    height: 1.2,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 12),
                Text(
                  'A Chronicle of Undeath',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontStyle: FontStyle.italic,
                    letterSpacing: 2,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 60),
                _buildButton(
                  context,
                  label: 'Nova Crônica',
                  onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const VampireCreationScreen()),
                  ),
                ),
                const SizedBox(height: 16),
                Consumer<GameProvider>(
                  builder: (context, provider, _) {
                    if (!provider.hasActiveGame) return const SizedBox.shrink();
                    return _buildButton(
                      context,
                      label: 'Continuar Jornada',
                      onPressed: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const GameScreen()),
                      ),
                    );
                  },
                ),
                const Spacer(),
                Text(
                  'Um jogo solitário de Tim Hutchings',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Colors.grey[600],
                    fontSize: 12,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildButton(BuildContext context, {required String label, required VoidCallback onPressed}) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF2C2C2C),
        foregroundColor: const Color(0xFFE0E0E0),
        padding: const EdgeInsets.symmetric(vertical: 18),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(4),
          side: const BorderSide(color: Color(0xFF3C3C3C)),
        ),
        elevation: 0,
      ),
      child: Text(
        label,
        style: const TextStyle(
          fontFamily: 'Merriweather',
          fontSize: 16,
          letterSpacing: 1,
        ),
      ),
    );
  }
}