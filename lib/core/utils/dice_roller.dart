import 'dart:math';

/// Motor de rolagem de dados do TYOV.
/// Regra: Rola d10 e d6, subtrai d6 de d10.
/// Positivo = avança N prompts. Negativo = recua N prompts. Zero = mesmo prompt.
class DiceRoller {
  static final Random _random = Random();

  static int rollD10() => _random.nextInt(10) + 1;
  static int rollD6() => _random.nextInt(6) + 1;
  static int rollMove() => rollD10() - rollD6();

  static DiceResult roll() {
    final d10 = rollD10();
    final d6 = rollD6();
    return DiceResult(d10: d10, d6: d6, move: d10 - d6);
  }
}

class DiceResult {
  final int d10;
  final int d6;
  final int move;

  const DiceResult({required this.d10, required this.d6, required this.move});
}
