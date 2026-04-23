// lib/engine/game_constants.dart
//
// Repositório completo de todos os 80 Prompts canônicos de
// Thousand Year Old Vampire, de Tim Hutchings.
//
// ESTRUTURA DE NAVEGAÇÃO (manual p.221-289):
//   — Cada número tem até 3 entradas: a, b, c.
//   — Prompts 72-80 são prompts de FIM DE JOGO (apenas variante 'a').
//   — Na 1ª visita ao número → resolve 'a'.
//   — Na 2ª visita → resolve 'b'.
//   — Na 3ª visita → resolve 'c'.
//   — Se todas as entradas foram visitadas → pula para o próximo prompt.
//
// TRADUÇÃO: Os textos foram traduzidos para o português mantendo
// fidelidade total às mecânicas e ao espírito do texto original.

/// Representa uma entrada individual de Prompt (a, b ou c).
class PromptEntry {
  final String letter;
  final String text;

  const PromptEntry({required this.letter, required this.text});
}

/// Repositório central de todos os Prompts do jogo.
class GameConstants {
  // ── Constantes Globais ────────────────────────────────────────────────────
  static const int maxMemories            = 5;
  static const int maxExperiencesPerMemory = 3;
  static const int maxDiaryMemories       = 4;

  /// Último prompt canônico (incluindo os de fim de jogo 72-80).
  static const int maxPromptNumber = 80;

  /// Primeiro prompt de fim de jogo (possuem apenas variante 'a').
  static const int firstEndingPrompt = 72;

  // ════════════════════════════════════════════════════════════════════════
  // BANCO DE DADOS COMPLETO DE PROMPTS (1–80)
  // ════════════════════════════════════════════════════════════════════════
  static final Map<int, List<PromptEntry>> prompts = {

    // ── 1 ──────────────────────────────────────────────────────────────────
    1: [
      PromptEntry(letter: 'a', text:
        'Na sua fome de sangue, você destrói alguém próximo. '
        'Mate um Personagem mortal. Crie um mortal se não houver nenhum disponível. '
        'Adquira a Habilidade Sedento de Sangue.'),
      PromptEntry(letter: 'b', text:
        'Você é dominado pelo pânico e mutila alguém próximo, '
        'transformando-o acidentalmente em um monstro como você. '
        'Converta um Personagem mortal amado em um imortal inimigo. '
        'Adquira a Habilidade Envergonhado.'),
      PromptEntry(letter: 'c', text:
        'Você é capturado e escravizado por uma entidade sobrenatural poderosa e maligna. '
        'Crie um Personagem imortal. Como você eventualmente escapa de sua servidão? '
        'Verifique uma Habilidade e adquira a Habilidade Humanos São Gado. '
        'Risque todos os Personagens mortais — cem anos se passaram. '
        'Adquira um Recurso que você usou para o mal enquanto servia seu antigo mestre.'),
    ],

    // ── 2 ──────────────────────────────────────────────────────────────────
    2: [
      PromptEntry(letter: 'a', text:
        'Horrorizado com sua nova natureza, você se retira da sociedade. '
        'Onde você se esconde? Como se alimenta? '
        'Crie um Recurso estacionário que o abrigue.'),
      PromptEntry(letter: 'b', text:
        'Você reinventa sua existência em torno do isolamento de seu esconderijo. '
        'Começa a trabalhar de forma artística, transformando seu ambiente. '
        'Como passa a apreciar a beleza ou o artesanato de uma nova forma? '
        'Crie uma Habilidade baseada em uma Memória.'),
      PromptEntry(letter: 'c', text:
        'Seu esconderijo é destruído por mortais. '
        'Que passos você havia tomado para garantir sua sobrevivência? '
        'Que vingança você inflige aos seus perseguidores? '
        'Degrade um Recurso em ruínas. Adquira a Habilidade Atos Vis.'),
    ],

    // ── 3 ──────────────────────────────────────────────────────────────────
    3: [
      PromptEntry(letter: 'a', text:
        'Um ente querido descobre sua condição e trabalha para ajudá-lo. '
        'Crie um Recurso que represente sua assistência. '
        'Crie um Personagem mortal se não houver nenhum disponível.'),
      PromptEntry(letter: 'b', text:
        'Você manipula este mortal a cometer atos atrozes em seu nome. '
        'O que faz quando ele hesita nessas tarefas horríveis? '
        'Adquira a Habilidade Humanos São Ferramentas.'),
      PromptEntry(letter: 'c', text:
        'Ao final da vida do mortal, você o converte em uma máquina de carne '
        'sem mente — uma coisa imortal da qual se alimenta. '
        'Que arrependimentos você tem? '
        'Mude o Personagem para um Recurso. Verifique uma Habilidade.'),
    ],

    // ── 4 ──────────────────────────────────────────────────────────────────
    4: [
      PromptEntry(letter: 'a', text:
        'Você é exposto e foge para uma região vizinha. '
        'Perca quaisquer Recursos estacionários. Verifique uma Habilidade. '
        'Um mortal foge com você. Que novo nome você adota entre esses estranhos?'),
      PromptEntry(letter: 'b', text:
        'Você é adotado por um culto estranho que o acolhe apesar '
        '(ou por causa) de sua origem estrangeira. '
        'Verifique uma Habilidade e crie um Recurso: O Culto Secreto. '
        'Como eles o encontraram? Que vil cerimônia de iniciação você passa? '
        'Eles sabem o que você é?'),
      PromptEntry(letter: 'c', text:
        'O Culto Secreto, sem seu conhecimento, realiza uma cerimônia sombria '
        'que transforma um Personagem mortal em uma coisa horrível, alienígena e imortal. '
        'Converta um Personagem mortal em um imortal inimigo. '
        'Quais objetivos alienígenas esse novo imortal persegue? '
        'O Culto o manipulou para ajudar nessa criação? '
        'Como isso muda seu relacionamento com o Culto?'),
    ],

    // ── 5 ──────────────────────────────────────────────────────────────────
    5: [
      PromptEntry(letter: 'a', text:
        'Você assassina alguém que ama ou respeita em vez de deixar que o exponham. '
        'Mate um Personagem. Verifique uma Habilidade. '
        'Se não tiver Personagens vivos, não mate ninguém e crie '
        'um Personagem mortal amado que você traiu.'),
      PromptEntry(letter: 'b', text:
        'Um Personagem que você vitimou vem até você em um sonho. '
        'Eles o amaldiçoam ou perdoam? Receba uma Marca.'),
      PromptEntry(letter: 'c', text:
        'O amor escondido em sua alma o impulsiona em uma busca tola por absolvição '
        'de alguma grande culpa. Que erro você tentou corrigir? '
        'Como falha e piora tudo muito, muito mais? '
        'Perca um Recurso. Verifique uma Habilidade.'),
    ],

    // ── 6 ──────────────────────────────────────────────────────────────────
    6: [
      PromptEntry(letter: 'a', text:
        'Um Personagem mortal começa a servi-lo. '
        'Quem é ele? Por que é atraído por você? '
        'Crie um novo Personagem mortal.'),
      PromptEntry(letter: 'b', text:
        'Um Personagem mortal confiável o trai de forma surpreendente. '
        'Perca um Recurso. Por que fizeram isso? Por que você os perdoa?'),
      PromptEntry(letter: 'c', text:
        'Um Personagem mortal se sacrifica para salvá-lo. '
        'Verifique uma Habilidade. '
        'Ganhe uma Habilidade relevante ao amor ou à confiança.'),
    ],

    // ── 7 ──────────────────────────────────────────────────────────────────
    7: [
      PromptEntry(letter: 'a', text:
        'Seu corpo manifesta uma característica relacionada ao vampiro que o criou. '
        'Como você se torna mais parecido com eles? '
        'Crie uma Habilidade que reflita isso.'),
      PromptEntry(letter: 'b', text:
        'As pessoas veem um horror em você que você não consegue perceber. '
        'Que Marca você possui sem saber? '
        'Crie uma Marca e um mortal suspeito que a viu. '
        'Que nome as pessoas lhe dão pelas costas?'),
      PromptEntry(letter: 'c', text:
        'Através de trabalho sombrio com ferro e fogo, você remove uma Marca. '
        'Registre uma Experiência de dor e sangue. De quem você culpa? '
        'Você pode remover uma Marca ou substituí-la por algo pior.'),
    ],

    // ── 8 ──────────────────────────────────────────────────────────────────
    8: [
      PromptEntry(letter: 'a', text:
        'Você é reconhecido por outra criatura como você. '
        'Crie um Personagem imortal, perca um Recurso e ganhe uma Habilidade. '
        'O que você perdeu para eles?'),
      PromptEntry(letter: 'b', text:
        'Você ganha vantagem sobre um Personagem imortal. '
        'O que você toma deles? O que aprende? '
        'Converta uma Memória em uma Habilidade; risque essa Memória. '
        'Ganhe um Recurso misterioso.'),
      PromptEntry(letter: 'c', text:
        'Um Personagem que você irritou tem aliados poderosos. '
        'Crie um novo Personagem imortal inimigo que é o rosto deste grupo misterioso. '
        'Verifique uma Habilidade para escapar de seu alcance. '
        'Adquira a Habilidade Hora de Ir. '
        'Mova-se para uma região distante e perca quaisquer Recursos estacionários. '
        'Tome um novo nome.'),
    ],

    // ── 9 ──────────────────────────────────────────────────────────────────
    9: [
      PromptEntry(letter: 'a', text:
        'Você desenvolve um sistema para se alimentar. '
        'Qual é? O que acontece com aqueles que morrem? '
        'Crie uma Habilidade que reflita isso.'),
      PromptEntry(letter: 'b', text:
        'Você não apenas bebe o sangue deles, mas também lucra financeiramente '
        'com suas vítimas! Como organiza isso? '
        'Que atrocidade comete para proteger esse sistema? '
        'Verifique uma Habilidade, crie um Recurso.'),
      PromptEntry(letter: 'c', text:
        'Outro Personagem usurpa seu sistema de alimentação e o melhora. '
        'Você rasteja de volta ao usurpador, implorando para ser readmitido? '
        'Se sim, ganhe a Habilidade Barriga no Chão. '
        'Se em vez disso construir um novo sistema do zero, '
        'verifique duas Habilidades e ganhe um Recurso.'),
    ],

    // ── 10 ─────────────────────────────────────────────────────────────────
    10: [
      PromptEntry(letter: 'a', text:
        'As estrelas giram acima de você na noite. As estações são um borrão. '
        'Você é como um autômato, inconsciente da passagem de décadas. '
        'Um século passa. Risque uma Memória. Risque todos os Personagens mortais.'),
      PromptEntry(letter: 'b', text:
        'Um artefato potente — religioso, mágico ou tecnológico — cai em suas mãos. '
        'Com ele, você pode refazer o mundo. O que é essa coisa? Quem a procura? '
        'Crie um Personagem mortal. Adicione o item como um Recurso. '
        'Se ainda o tiver quando alcançar qualquer resultado de fim de jogo, '
        'você pode reescrever o final como desejar. '
        'Deve perder este item primeiro se perder Recursos em encontro com imortal.'),
      PromptEntry(letter: 'c', text:
        'Enquanto brinca com o artefato, você acidentalmente traz o fim dos tempos. '
        'Demônios se erguem, anjos caem, espíritos se manifestam. '
        'Populações humanas são recrutadas em uma guerra que durará séculos. '
        'Crie um Personagem ou Recurso que represente a manifestação de um conflito sobrenatural. '
        'Crie dois Personagens imortais alinhados com cada lado do conflito '
        'que agora estão interessados em seu Vampiro.'),
    ],

    // ── 11 ─────────────────────────────────────────────────────────────────
    11: [
      PromptEntry(letter: 'a', text:
        'Como você encontra consolo para a fome que ruge dentro de você? '
        'Você pode perder uma Habilidade verificada ou não verificada.'),
      PromptEntry(letter: 'b', text:
        'Você descobre um foco interno que lhe permite manter controle '
        'de sua natureza vampírica. '
        'Perca uma Memória violenta e tome a Habilidade Eu Controlo a Besta. '
        'Reescreva qualquer Habilidade não verificada como algo novo. '
        'Que novo nome você toma para se distanciar do que era? '
        'Como o nome é simbólico?'),
      PromptEntry(letter: 'c', text:
        'Seu controle se rompe. Você mata e se delicia no sangue. '
        'Você É sua fome. '
        'Quais foram as últimas palavras de seu Personagem amigo mais próximo '
        '— mortal ou imortal — enquanto você se festejava nele? '
        'Mude uma Memória querida para uma mentira em que você mata para se proteger. '
        'Crie uma Habilidade que invoca o nome de um Personagem morto de forma zombeteira.'),
    ],

    // ── 12 ─────────────────────────────────────────────────────────────────
    12: [
      PromptEntry(letter: 'a', text:
        'Novas leis ou costumes sociais dificultam sua camuflagem entre a população. '
        'Como você quase é apanhado e destruído? '
        'Verifique uma Habilidade. Crie uma Habilidade. '
        'Crie um mortal criminoso que o auxilia.'),
      PromptEntry(letter: 'b', text:
        'Trabalhando ao longo de gerações, você muda as leis da sociedade a seu favor. '
        'Como você dobra os líderes à sua vontade? O que você muda? '
        'Crie um Recurso.'),
      PromptEntry(letter: 'c', text:
        'Um protegido mortal o supera. '
        'Ele é mais inteligente, cruel e capaz do que você jamais poderá ser. '
        'Eles o trancam em uma masmorra — para qual propósito o utilizam? '
        'Crie um Personagem mortal perverso.'),
    ],

    // ── 13 ─────────────────────────────────────────────────────────────────
    13: [
      PromptEntry(letter: 'a', text:
        'Gerações da mesma família o servem. '
        'Esta linhagem começa de qualquer Personagem mortal vivo, '
        'ou dos descendentes de um Personagem mortal morto. '
        'Que rituais bizarros eles vinculam à sua servidão? '
        'Perca um Recurso e crie o Recurso Servo da Linhagem.'),
      PromptEntry(letter: 'b', text:
        'Seus servos são numerosos, entusiasmados e às vezes inúteis. '
        'Crie uma Habilidade baseada em uma Memória — '
        'esta é a Habilidade que você usa para controlá-los.'),
      PromptEntry(letter: 'c', text:
        'Seus servos lhe trazem um presente que você não quer. '
        'Crie um Recurso problemático.'),
    ],

    // ── 14 ─────────────────────────────────────────────────────────────────
    14: [
      PromptEntry(letter: 'a', text:
        'Um Personagem inimigo usa um Recurso perdido para virar seus poucos amigos contra você. '
        'Verifique três Habilidades para recuperar o Recurso, '
        'ou verifique uma Habilidade para mal sobreviver. '
        'Que ex-amigo você matou? Para onde você foge?'),
      PromptEntry(letter: 'b', text:
        'Você nasceu em um tempo e lugar muito diferente do atual. '
        'Que valores você deve deixar de lado para sobreviver neste mundo estranho? '
        'Crie uma Habilidade contemporânea adequada baseada em sua Memória mais recente. '
        'Que novo nome você adotou recentemente?'),
      PromptEntry(letter: 'c', text:
        'Como você sobe a uma posição de liderança neste lugar? '
        'Que vizinhos ou populações você subjuga pela guerra e violência? '
        'Ganhe um Recurso que você tomou de alguém que queria apenas paz.'),
    ],

    // ── 15 ─────────────────────────────────────────────────────────────────
    15: [
      PromptEntry(letter: 'a', text:
        'Enquanto viajava, você entra em conflito com outro imortal. '
        'Ganhe uma Marca. Quem são eles? Que truque você usou? '
        'Crie um novo Personagem imortal.'),
      PromptEntry(letter: 'b', text:
        'Um imortal se revela muito mais do que aparenta. '
        'Verifique uma Habilidade ou perca um Recurso ou Memória. '
        'Ganhe um Recurso ou Habilidade.'),
      PromptEntry(letter: 'c', text:
        'Como a sociedade humana muda drasticamente devido à interferência '
        'de imortais como você? Quem se beneficia? Que Recurso você perde? '
        'Ganhe um Recurso, Habilidade ou Marca.'),
    ],

    // ── 16 ─────────────────────────────────────────────────────────────────
    16: [
      PromptEntry(letter: 'a', text:
        'Alguns mortais se uniram para caçá-lo, bem armados e sábios aos seus truques. '
        'Como os derrota ou evade? '
        'Crie um caçador mortal relacionado a uma de suas Habilidades verificadas. '
        'Verifique uma Habilidade.'),
      PromptEntry(letter: 'b', text:
        'Os caçadores são persistentes, capazes e bem informados. '
        'Sabem coisas sobre você que você não sabe. '
        'Crie uma Marca que é revelada em um confronto. '
        'Você é forçado a se esconder em um ermo despovoado. '
        'Perca quaisquer Recursos estacionários. '
        'Aprenda uma nova Habilidade relacionada a essa região desolada. '
        'Que novo nome vem a você na solidão?'),
      PromptEntry(letter: 'c', text:
        'Retornando à civilização, você exerce uma vingança terrível sobre '
        'os descendentes infelizes de seus perseguidores. '
        'Canções serão cantadas de seu sofrimento por mil anos. '
        'Historiadores o usarão como referência de maldade. '
        'Crie um Personagem mortal que era inocente e bom até você exigir seu tributo. '
        'Não escreva os atos que cometeu contra essas pessoas.'),
    ],

    // ── 17 ─────────────────────────────────────────────────────────────────
    17: [
      PromptEntry(letter: 'a', text:
        'Você comete um assassinato desprezível, mas não pelo bem de se alimentar. '
        'Por quê? Verifique uma Habilidade. '
        'Remova um Personagem mortal, se quiser.'),
      PromptEntry(letter: 'b', text:
        'Você é perseguido por seu crime. '
        'Verifique uma Habilidade, perca um Recurso. '
        'Confesse seu crime a qualquer Personagem. '
        'Converta um inimigo em amigo ou um amigo em inimigo. '
        'Se precisar criar um Personagem, vocês se tornam amantes.'),
      PromptEntry(letter: 'c', text:
        'Você duela com um Personagem amado — crie um se não houver nenhum. '
        'Verifique uma Habilidade violenta ou Recurso apropriado e vença matando-o, '
        'ou ganhe uma Marca e fuja para outra terra.'),
    ],

    // ── 18 ─────────────────────────────────────────────────────────────────
    18: [
      PromptEntry(letter: 'a', text:
        'Você se alimentou por tempo demais em um lugar, '
        'destruindo uma comunidade ou grupo social. '
        'Quem eram eles? Como o último membro da comunidade morreu? '
        'Ganhe um Recurso saqueado, perca um Recurso.'),
      PromptEntry(letter: 'b', text:
        'Um pária da comunidade sobreviveu e jura se vingar de você. '
        'Como você o conhecia? Como ele soube como apanhá-lo em seu ponto mais vulnerável? '
        'Crie um Personagem mortal determinado a destruí-lo.'),
      PromptEntry(letter: 'c', text:
        'Você é expulso da terra. '
        'Perca quaisquer Recursos estacionários. '
        'Verifique uma Habilidade para escapar, duas para destruir seu perseguidor, '
        'três para fazer as pazes.'),
    ],

    // ── 19 ─────────────────────────────────────────────────────────────────
    19: [
      PromptEntry(letter: 'a', text:
        'Dois Personagens amigos se envolvem em um conflito fratricida. '
        'Envolva-se e verifique uma Habilidade. '
        'Crie até dois Personagens, se necessário. '
        'Como você lucra? Ganhe um Recurso.'),
      PromptEntry(letter: 'b', text:
        'Você maquina enquanto seus amigos fazem guerra entre si. '
        'Manipule o conflito para destruir qualquer Personagem.'),
      PromptEntry(letter: 'c', text:
        'Luta demais, sangue demais. '
        'Atuando como pacificador, você tenta encerrar o conflito entre ex-amigos, '
        'mas ambos se voltam contra você. '
        'Perca um Recurso. Ganhe uma Marca.'),
    ],

    // ── 20 ─────────────────────────────────────────────────────────────────
    20: [
      PromptEntry(letter: 'a', text:
        'Há uma grande mudança na forma como a sociedade movimenta bens. '
        'Como isso joga a seu favor? '
        'Verifique uma Habilidade. Crie uma Habilidade baseada em uma Memória.'),
      PromptEntry(letter: 'b', text:
        'Seu estado vampírico permite manipular pessoas ao longo de gerações, '
        'usando-as a seu favor. '
        'Crie um Recurso estacionário e um Recurso ostentoso '
        'que simboliza riqueza e poder.'),
      PromptEntry(letter: 'c', text:
        'Viver de investimentos e aluguéis te torna preguiçoso e embota seu instinto de caça. '
        'Verifique uma Habilidade cruel ou gananciosa, '
        'perca uma Habilidade verificada relacionada à criatividade ou esforço. '
        'Ganhe um Recurso estacionário que você não mereceu verdadeiramente.'),
    ],

    // ── 21 ─────────────────────────────────────────────────────────────────
    21: [
      PromptEntry(letter: 'a', text:
        'Você fica preso ao ar livre quando o sol nasce '
        'e se abriga em um lugar onde não deveria estar. '
        'Uma criança o descobre e faz amizade com você. '
        'Crie um Personagem mortal criança e registre uma Experiência humanizadora.'),
      PromptEntry(letter: 'b', text:
        'A criança lhe ensina a apreciar o mundo novamente. '
        'Você vê coisas pequenas, você sorri. '
        'Crie uma Habilidade baseada em uma Memória agradável.'),
      PromptEntry(letter: 'c', text:
        'Décadas se passam. A criança morreu de velhice. '
        'Você está diante de seu túmulo. '
        'O que mais você poderia ter feito para tornar a vida dela melhor? '
        'Como você a traiu? '
        'Risque esse Personagem com grande cerimônia.'),
    ],

    // ── 22 ─────────────────────────────────────────────────────────────────
    22: [
      PromptEntry(letter: 'a', text:
        'Crie um Personagem mortal. '
        'Você o moldou desde a infância para ser exatamente o que quer. '
        'Perca um Recurso.'),
      PromptEntry(letter: 'b', text:
        'Crie um Personagem mortal. '
        'Você o moldou desde a infância para ser exatamente o que quer. '
        'Perca um Recurso.'),
      PromptEntry(letter: 'c', text:
        'Você se torna um solitário arraigado no presente, '
        'manipulando centenas de fios para ficar alimentado e seguro. '
        'Perca um slot de Memória permanentemente. '
        'Tome a Habilidade Astúcia Feral.'),
    ],

    // ── 23 ─────────────────────────────────────────────────────────────────
    23: [
      PromptEntry(letter: 'a', text:
        'Você domina uma nova ciência estranha ou campo do conhecimento. '
        'Como sua natureza vampírica lhe dá visão especial nesses estudos? '
        'Crie uma Habilidade adequada baseada em uma Memória.'),
      PromptEntry(letter: 'b', text:
        'Você inicia uma longa correspondência e se apaixona. '
        'Crie um Personagem mortal. '
        'Vá até eles cedendo um Recurso, '
        'ou sufoque o amor e perca uma Memória.'),
      PromptEntry(letter: 'c', text:
        'Seu amor mortal morre pelas maquinações de outro Personagem, '
        'a menos que você verifique uma Habilidade. '
        'Se os salvar, eles morrerão de doença, acidente ou velhice de qualquer jeito. '
        'De qualquer forma, guarda um objeto pelo qual se lembrará deles. '
        'Crie um Recurso.'),
    ],

    // ── 24 ─────────────────────────────────────────────────────────────────
    24: [
      PromptEntry(letter: 'a', text:
        'Você é forçado a adotar um novo nome. Por quê?'),
      PromptEntry(letter: 'b', text:
        'Apague a primeira frase de quaisquer duas Memórias. '
        'Você não sabe bem por quê. '
        'Não crie uma Experiência sobre isso.'),
      PromptEntry(letter: 'c', text:
        'Um lugar é igual a outro para você, '
        'e você simplesmente para de retornar para casa. '
        'Perca um Recurso estacionário. Para onde você vaga?'),
    ],

    // ── 25 ─────────────────────────────────────────────────────────────────
    25: [
      PromptEntry(letter: 'a', text:
        'Seus métodos para obter vítimas não são mais eficazes. O que mudou? '
        'Perca um Recurso e crie uma Habilidade '
        'que descreve suas novas técnicas de alimentação.'),
      PromptEntry(letter: 'b', text:
        'Que trabalhos físicos são necessários para utilizar esse método? '
        'Crie uma Habilidade simples e prática e risque uma Memória.'),
      PromptEntry(letter: 'c', text:
        'Um Personagem mortal descobre seu sistema de alimentação. '
        'Que argumento convincente usa para fazê-lo abandoná-lo? '
        'Verifique uma Habilidade.'),
    ],

    // ── 26 ─────────────────────────────────────────────────────────────────
    26: [
      PromptEntry(letter: 'a', text:
        'Você cria acidentalmente um vampiro por uma alimentação descuidada. '
        'Crie um Personagem imortal a partir de um Personagem mortal existente. '
        'Por que você não o destrói? Verifique uma Habilidade.'),
      PromptEntry(letter: 'b', text:
        'Esse Personagem imortal espreita nas franjas de sua existência. '
        'Torna-se a encarnação de uma de suas Habilidades verificadas menos saborosas. '
        'Como ele age quando seus caminhos se cruzam? '
        'Que presente perturbador ele lhe dá? Crie um Recurso.'),
      PromptEntry(letter: 'c', text:
        'Esse Personagem imortal cai nas mãos de mortais, '
        'pondo indiretamente sua existência em perigo. '
        'Salve-o verificando três Habilidades. '
        'Perca três Recursos se não o salvar. '
        'Se não puder perder todos os três Recursos, perca o máximo possível e fuja. '
        'A partir de agora todos os humanos sabem que vampiros são reais.'),
    ],

    // ── 27 ─────────────────────────────────────────────────────────────────
    27: [
      PromptEntry(letter: 'a', text:
        'Guerras assolam a região em que você reside. '
        'Você se retira para um refúgio secreto, aguardando passarem. '
        'Perca um Recurso.'),
      PromptEntry(letter: 'b', text:
        'Seus modos secretivos resultam em sua prisão como espião. '
        'Verifique uma Habilidade para escapar, ou perca um Recurso '
        'e ganhe uma Marca dos experimentos realizados em você. '
        'De qualquer forma, crie um mortal que lidera uma organização '
        'bem financiada que coloca em perigo criaturas como você.'),
      PromptEntry(letter: 'c', text:
        'Você se torna um espião, traindo a terra que chama de lar. '
        'Ganhe dois Recursos. Verifique uma Habilidade, ganhe uma Habilidade, '
        'desverifique uma Habilidade antiga e surpreendente. '
        'Qual Personagem sofre e morre por causa de suas ações?'),
    ],

    // ── 28 ─────────────────────────────────────────────────────────────────
    28: [
      PromptEntry(letter: 'a', text:
        'Um Personagem mortal morto há muito retorna. '
        'O que eles querem de você? Como sobreviveram à morte? '
        'Você só os reconhece se ainda tiver uma Memória relacionada. '
        'Verifique uma Habilidade.'),
      PromptEntry(letter: 'b', text:
        'Que perigo eles atraem sobre você? '
        'Crie um novo Personagem inimigo, mortal ou imortal. '
        'Verifique uma Habilidade ou perca um Recurso.'),
      PromptEntry(letter: 'c', text:
        'Você é caçado sem cessar por seres sobrenaturais potentes. '
        'Descreva os métodos que desenvolve para evitar a detecção. '
        'Perca uma Memória para ganhar uma Habilidade ou Recurso, '
        'ou não perca uma Memória e crie um servo mortal.'),
    ],

    // ── 29 ─────────────────────────────────────────────────────────────────
    29: [
      PromptEntry(letter: 'a', text:
        'Você é exposto como monstro e foge para uma terra distante. '
        'Perca quaisquer Recursos estacionários. '
        'Você não conhece o idioma deste novo lugar. '
        'Como você supera esse obstáculo? Que novo nome você toma?'),
      PromptEntry(letter: 'b', text:
        'Você se disfarça com uma persona inteiramente nova. '
        'Pegue uma Memória antiga e modifique-a para torná-la contemporânea e sem graça. '
        'Crie uma Habilidade baseada em se misturar.'),
      PromptEntry(letter: 'c', text:
        'Você se perde em sua personalidade assumida. '
        'Perca suas Memórias mais antiga e mais recente. '
        'Jogue fora seu Diário. '
        'Crie uma Habilidade e um Recurso ligados à sua nova vida.'),
    ],

    // ── 30 ─────────────────────────────────────────────────────────────────
    30: [
      PromptEntry(letter: 'a', text:
        'Que normas sociais você esqueceu? '
        'Perca uma Habilidade verificada.'),
      PromptEntry(letter: 'b', text:
        'Você sente um amor proibido pelas convenções dos mortais ao redor. '
        'Crie um novo Personagem. Perca um Recurso.'),
      PromptEntry(letter: 'c', text:
        'Você se reinventa e como se relaciona com o mundo. '
        'Desmarque uma Habilidade (ela volta ao estado não verificado).'),
    ],

    // ── 31 ─────────────────────────────────────────────────────────────────
    31: [
      PromptEntry(letter: 'a', text:
        'Você cai em um sono profundo por cem anos. '
        'Risque quaisquer Personagens mortais.'),
      PromptEntry(letter: 'b', text:
        'Você reconhece o descendente de um mortal morto que aparece em uma de suas Memórias '
        'e se sente compelido a fazer sua aquintância. '
        'Como você compartilha conhecimento sobre o ancestral '
        'sem revelar sua natureza monstruosa? Como essa conversa é estranha? '
        'Ganhe uma Habilidade contemporânea e inesperada. '
        'Crie um Personagem mortal — um novo amigo.'),
      PromptEntry(letter: 'c', text:
        'Seu amigo mortal descobre documentos familiares que revelam o que você é. '
        'Como o relacionamento muda? '
        'Você pode recuperar uma Memória esquecida relacionada ao ancestral do mortal.'),
    ],

    // ── 32 ─────────────────────────────────────────────────────────────────
    32: [
      PromptEntry(letter: 'a', text:
        'Você mantém um prisioneiro. Por que essa pessoa em particular? '
        'Por que você não se alimenta dela? '
        'Crie um Personagem e uma Habilidade relacionada a mantê-la cativa.'),
      PromptEntry(letter: 'b', text:
        'Mortais resgatam seu prisioneiro. '
        'Crie dois mortais resgatadores. Perca um Recurso.'),
      PromptEntry(letter: 'c', text:
        'Seu prisioneiro retorna a você, mas em seus próprios termos. '
        'Que estranho novo relacionamento é este?'),
    ],

    // ── 33 ─────────────────────────────────────────────────────────────────
    33: [
      PromptEntry(letter: 'a', text:
        'Você sabe onde ficam as coisas antigas. '
        'Crie um Recurso e transforme um Personagem inimigo em amigo.'),
      PromptEntry(letter: 'b', text:
        'Você publica um livro ou de outro modo petrifica uma Memória '
        '(atual ou de seu Diário) de forma que nunca possa ser perdida. '
        'Marque a Memória com uma estrela (★) e torne-a ligeiramente menos interessante. '
        'Esta Memória nunca mais poderá ser alterada ou riscada. '
        'Ela não ocupa mais um slot de Memória.'),
      PromptEntry(letter: 'c', text:
        'Uma enorme mudança de poder acontece no reino mortal. '
        'Governos caem, guerras são travadas, uma nova ordem é criada. '
        'Quem se beneficia? Verifique uma Habilidade. '
        'Cometa atos atrozes para ganhar um Recurso relacionado '
        'a controlar pessoas inocentes. '
        'Tome a Habilidade Junte-se ao Lado Vencedor '
        'ou em vez disso verifique duas Habilidades.'),
    ],

    // ── 34 ─────────────────────────────────────────────────────────────────
    34: [
      PromptEntry(letter: 'a', text:
        'Você destrói algo importante para você em uma raiva sem propósito. '
        'Perca uma Memória preciosa ou destrua um Recurso.'),
      PromptEntry(letter: 'b', text:
        'Seus frenesis aterrorizam até mesmo você. '
        'Você aprende a controlá-los ou escolhe abraçar esse horror? '
        'Mate um Personagem mortal, se houver um, ou crie uma Marca se não houver.'),
      PromptEntry(letter: 'c', text:
        'Arranque a própria pele do rosto numa tentativa de expurgar '
        'a humanidade remanescente. '
        'Crie uma Marca. Como você cobre sua desfiguração daqui para frente?'),
    ],

    // ── 35 ─────────────────────────────────────────────────────────────────
    35: [
      PromptEntry(letter: 'a', text:
        'Você encontra o descendente de um velho inimigo e o ajuda de alguma forma. '
        'Por que você fez isso? Verifique uma Habilidade. '
        'Crie um Personagem mortal.'),
      PromptEntry(letter: 'b', text:
        'Eles recompensam sua gentileza atacando aqueles que percebem como seus inimigos. '
        'Um Personagem é morto.'),
      PromptEntry(letter: 'c', text:
        'O mortal está em grave perigo. '
        'Verifique uma Habilidade ou perca um Recurso para salvá-lo; '
        'caso contrário, ele morre de forma terrível.'),
    ],

    // ── 36 ─────────────────────────────────────────────────────────────────
    36: [
      PromptEntry(letter: 'a', text:
        'As ilusões que você pratica enganam até você mesmo. '
        'Combine quaisquer três Características para fabricar uma Experiência '
        'que você acredita ser verdadeira.'),
      PromptEntry(letter: 'b', text:
        'Puna alguém por causa dessa Memória falsa. '
        'Você mata ou mutila um Personagem. Verifique uma Habilidade. '
        'Tome a Habilidade Eu Sei o que é Real.'),
      PromptEntry(letter: 'c', text:
        'Uma de suas Memórias reais se revela completamente fabricada — '
        'um sonho febril tecido de teias de aranha. '
        'Apague completamente uma Memória.'),
    ],

    // ── 37 ─────────────────────────────────────────────────────────────────
    37: [
      PromptEntry(letter: 'a', text:
        'As coisas viram pó. '
        'Perca um Recurso para o qual não há uma Memória correspondente. '
        'Não crie uma nova Experiência para este Prompt — '
        'simplesmente acontece enquanto você olha em silêncio.'),
      PromptEntry(letter: 'b', text:
        'Você é uma criatura com hábitos de origem desconhecida. '
        'Perca uma Habilidade não verificada para a qual não há uma Memória correspondente.'),
      PromptEntry(letter: 'c', text:
        'Seus pensamentos estão calcificando, seus hábitos são tiranos. '
        'Você quase é capturado por um inimigo que estudou seus padrões por muitos anos. '
        'Quebre um Recurso e o refaça em algo novo e surpreendente.'),
    ],

    // ── 38 ─────────────────────────────────────────────────────────────────
    38: [
      PromptEntry(letter: 'a', text:
        'Todo o seu ser se centra em seus sentidos e sua fome. '
        'Crie uma Habilidade que demonstre sua natureza vampírica selvagem '
        'e perca uma Memória existente.'),
      PromptEntry(letter: 'b', text:
        'Você se move diferentemente dos humanos '
        'e eles inconscientemente percebem isso. '
        'Crie uma Marca.'),
      PromptEntry(letter: 'c', text:
        'Você sempre encontra os frágeis, os fracos, os vulneráveis. '
        'Tome a Habilidade Ceiife o Rebanho. '
        'Não olhe nos olhos dos fortes. Eles não são para você.'),
    ],

    // ── 39 ─────────────────────────────────────────────────────────────────
    39: [
      PromptEntry(letter: 'a', text:
        'A idade danificou seu Diário. '
        'Risque três substantivos das Memórias em seu Diário, '
        'começando pela entrada mais antiga. '
        'Se não tiver Diário, faça isso com os primeiros três substantivos '
        'em uma Memória de idade mediana.'),
      PromptEntry(letter: 'b', text:
        'Você faz uma nova cópia de seu Diário em ruínas. '
        'Em sua Memória de Diário mais recente, troque dois verbos um pelo outro. '
        'Se não tiver Diário, risque três verbos em suas Memórias mais recentes.'),
      PromptEntry(letter: 'c', text:
        'Encontre uma ficha de personagem de uma partida anterior deste jogo. '
        'Troque uma Memória por uma daquele personagem. '
        '(Use criatividade livre: invente ou adapte uma Memória de outro vampiro.)'),
    ],

    // ── 40 ─────────────────────────────────────────────────────────────────
    40: [
      PromptEntry(letter: 'a', text:
        'Como você se esconde enquanto dorme? '
        'Que passos você tomou para proteção? '
        'Verifique uma Habilidade e crie um Recurso. '
        'Crie um Personagem servo mortal, se quiser.'),
      PromptEntry(letter: 'b', text:
        'Você é abordado por um Personagem sobrenatural desconhecido. '
        'Eles o levam em uma jornada bizarra, '
        'então oferecem consolo espiritual em troca de uma promessa terrível. '
        'O que eles exigem? Você aceitará? Se aceitar, ganhe uma Habilidade.'),
      PromptEntry(letter: 'c', text:
        'Os seres potentes que habitam os espaços além da vista '
        'foram revelados a você e nada será o mesmo jamais. '
        'Deixe este mundo bizarro influenciar pesadamente o restante do seu jogo. '
        'Tome a Habilidade Eu Vejo Entre as Coisas.'),
    ],

    // ── 41 ─────────────────────────────────────────────────────────────────
    41: [
      PromptEntry(letter: 'a', text:
        'Seu corpo se distancia das preocupações humanas. '
        'Perca um slot de Memória permanentemente. '
        'Apague seu nome mais antigo ainda existente.'),
      PromptEntry(letter: 'b', text:
        'Uma convenção social ou tabu de alguma parte '
        'há muito esquecida de sua existência está gravado em seu ser. '
        'O que é? Como isso dificulta sua movimentação na sociedade? '
        'Crie uma Marca.'),
      PromptEntry(letter: 'c', text:
        'Um fantasma o assombra, embora você não saiba '
        'se é real ou uma manifestação de loucura. '
        'Traga de volta um Personagem morto há muito como espírito.'),
    ],

    // ── 42 ─────────────────────────────────────────────────────────────────
    42: [
      PromptEntry(letter: 'a', text:
        'Que peça de tecnologia contemporânea você não consegue interagir '
        'devido à sua natureza vampírica? '
        'Como seu primeiro encontro com essa tecnologia quase o destruiu? '
        'Verifique uma Habilidade.'),
      PromptEntry(letter: 'b', text:
        'Você faz a aquintância de um grupo de mortais '
        'que compartilha interesse em um Recurso que você possui. '
        'É um clube? São amigos? '
        'Crie três Personagens mortais. '
        'Desenvolva uma Habilidade relacionada ao Recurso em questão.'),
      PromptEntry(letter: 'c', text:
        'Décadas se passam. Você permanece sem envelhecer '
        'enquanto seus amigos murcham lentamente; '
        'você deve partir ou ser exposto como monstro. '
        'Fique do lado de fora na escuridão, '
        'observando-os rir enquanto contam histórias de como sentem sua falta.'),
    ],

    // ── 43 ─────────────────────────────────────────────────────────────────
    43: [
      PromptEntry(letter: 'a', text:
        'Você tem modos arcaicos apesar de seu foco em se misturar. '
        'Crie um Recurso baseado em uma Habilidade verificada que reflita isso.'),
      PromptEntry(letter: 'b', text:
        'Troque os substantivos próprios entre duas Memórias. '
        'Não crie uma Experiência sobre isso.'),
      PromptEntry(letter: 'c', text:
        'Examinar um Recurso que você possui desperta uma Memória esquecida. '
        'Aquele Recurso já pertenceu a outro Personagem, mas você havia esquecido. '
        'Ganhe tremenda visão sobre sua história ao recordar esta Memória. '
        'Escreva esta Experiência esquecida em uma Memória ou diretamente em um Diário. '
        'Para ser claro: você está criando uma nova Experiência "esquecida", '
        'não trazendo de volta uma Memória que riscou.'),
    ],

    // ── 44 ─────────────────────────────────────────────────────────────────
    44: [
      PromptEntry(letter: 'a', text:
        'Um Personagem imortal que você conheceu retorna para cobrar uma dívida. '
        'O que é? Como eles mudaram? Você paga de bom grado? '
        'Se tiver uma Memória deste Personagem, perca dois Recursos; '
        'se não tiver, perca três Recursos e verifique uma Habilidade.'),
      PromptEntry(letter: 'b', text:
        'O que eles fizeram para enviar você ao desespero mais profundo? '
        'Apague sua Memória mais antiga. Você nunca a recuperará. '
        'Ganhe uma Habilidade.'),
      PromptEntry(letter: 'c', text:
        'Você elabora um plano e o executa com eficiência implacável, '
        'trazendo morte e destruição a um Personagem imortal. '
        'Você pode recuperar um Recurso que eles tomaram, ou destruí-los. '
        'Verifique uma Habilidade.'),
    ],

    // ── 45 ─────────────────────────────────────────────────────────────────
    45: [
      PromptEntry(letter: 'a', text:
        'Seu corpo está passando por mais corrupção e mudança. '
        'Quando você percebe primeiro essas novas alterações? '
        'Crie uma Marca.'),
      PromptEntry(letter: 'b', text:
        'Seu corpo está se tornando mais eficaz à medida que se torna menos humano. '
        'Crie uma Habilidade baseada em uma de suas Marcas.'),
      PromptEntry(letter: 'c', text:
        'Você encontra companheirismo em um grupo de mortais '
        'que de alguma forma estão fora da sociedade. '
        'Eles sabem o que você é? Se importariam? '
        'Crie dois Personagens mortais amigos, '
        'cada um relacionado a uma de suas Marcas.'),
    ],

    // ── 46 ─────────────────────────────────────────────────────────────────
    46: [
      PromptEntry(letter: 'a', text:
        'Você é exposto e foge para uma terra distante. '
        'Converta quaisquer Recursos estacionários em um novo Recurso '
        'representando dinheiro ou tesouro portátil. '
        'Sob que nome você viaja? '
        'Que profissão você alega quando se instala?'),
      PromptEntry(letter: 'b', text:
        'Você foge novamente, desta vez para um enclave ou colônia distante. '
        'Como você usa o domínio colonial a seu favor? '
        'Escolha uma Habilidade: Ocupante, Insurgente, Discreto ou Nativo, '
        'junto com um nome novo apropriado.'),
      PromptEntry(letter: 'c', text:
        'Revolução! Como um estrangeiro suspeito, você é aprisionado. '
        'Escape verificando duas Habilidades '
        'ou subornando sua saída com dois Recursos. '
        'Gaste um Recurso adicional para resgatar quaisquer companheiros de viagem.'),
    ],

    // ── 47 ─────────────────────────────────────────────────────────────────
    47: [
      PromptEntry(letter: 'a', text:
        'O mundo evoluiu de formas que você não consegue compreender, '
        'fazendo-o perder uma boa quantidade de riqueza. O que aconteceu? '
        'Verifique uma Habilidade. '
        'Crie uma Habilidade que esperançosamente evitará que isso aconteça novamente. '
        'Perca um Recurso.'),
      PromptEntry(letter: 'b', text:
        'Você tem pessoas indefesas sob seus cuidados. '
        'Crie uma Habilidade que ajude a explorá-las. '
        'Derive-a de uma Memória feliz.'),
      PromptEntry(letter: 'c', text:
        'Você fica impressionado com o espírito combativo de uma de suas vítimas. '
        'O que eles fizeram? Como te lembram de suas próprias memórias mais antigas? '
        'Eles sobreviveram? Crie um Personagem mortal.'),
    ],

    // ── 48 ─────────────────────────────────────────────────────────────────
    48: [
      PromptEntry(letter: 'a', text:
        'Você acorda coberto de pó. Gerações se passaram. '
        'Seu lugar de repouso foi selado. Como você escapa? '
        'Perca um Recurso. Risque todos os Personagens mortais.'),
      PromptEntry(letter: 'b', text:
        'Um Mortal que você pensava morto ainda está vivo, de alguma forma. '
        'Notável! Traga de volta o Personagem mortal riscado mais recentemente.'),
      PromptEntry(letter: 'c', text:
        'Em seu longo sonho, você descobre um caminho para terras além do real — '
        'um lugar fantástico de enormes terrores e grande beleza. '
        'Você pode abandonar esta Terra e ir para onde ninguém pode segui-lo; '
        'deixe para trás todos os Personagens, Marcas e Recursos '
        'exceto uma Espada de Prata e retorne ao Prompt 10. '
        'Prossiga a partir daí, um vampiro sem Marcas em um reino de sonhos. '
        'Se cair neste Prompt uma segunda vez, você acorda e nunca pode retornar. '
        'Se não viajar para este sonho, tome o Recurso '
        'Um Livro Manuscrito de Sonhos Fantásticos.'),
    ],

    // ── 49 ─────────────────────────────────────────────────────────────────
    49: [
      PromptEntry(letter: 'a', text:
        'Que Habilidade simples e prática se mostra inestimável '
        'em sua existência estranha? Como a aprendeu? '
        'Crie uma Habilidade.'),
      PromptEntry(letter: 'b', text:
        'Como você veio a estar em um lugar de trabalhadores comuns? '
        'Que Habilidade verificada anteriormente os convenceu a aceitá-lo? '
        'Como foi aquela noite de camaradagem? '
        'Crie um Personagem mortal. Verifique uma Habilidade.'),
      PromptEntry(letter: 'c', text:
        'Seus novos amigos se tornam uma fonte de alimento. '
        'Crie um Recurso que reflita isso.'),
    ],

    // ── 50 ─────────────────────────────────────────────────────────────────
    50: [
      PromptEntry(letter: 'a', text:
        'Você é capturado em uma armadilha montada para mortais predadores. '
        'Que tipo de criminoso se pensa que você é? '
        'Como essa experiência ajuda a predar mortais melhor? '
        'Crie uma nova Habilidade que mancha a pureza de uma Memória agradável.'),
      PromptEntry(letter: 'b', text:
        'Você quase é descoberto e deve mudar drasticamente seus padrões de caça. '
        'Torne-se membro das classes mais baixas e perca um Recurso. '
        'Se já for das classes mais baixas, torne-se das mais altas e verifique uma Habilidade.'),
      PromptEntry(letter: 'c', text:
        'Você se junta a mortais predadores. '
        'Crie um Personagem mortal repugnante que se torna seu associado. '
        'Até você tem medo dessas pessoas. Por quê?'),
    ],

    // ── 51 ─────────────────────────────────────────────────────────────────
    51: [
      PromptEntry(letter: 'a', text:
        'Quando você sente fome demais, torna-se uma criatura caçadora '
        'desprovida de intelecto. '
        'Perca uma Experiência aleatória de uma Memória '
        'em algum lugar no meio de sua lista de Memórias.'),
      PromptEntry(letter: 'b', text:
        'Você encontra companheirismo em algo que não é humano. '
        'É um animal, ou talvez algo inanimado? '
        'Como você interage com ele? Como o encontrou, ou ele o encontrou? '
        'Crie um Personagem ou Recurso para representar este companheiro.'),
      PromptEntry(letter: 'c', text:
        'Todas as coisas terminam, mas aparentemente não isto. '
        'Um Personagem mortal pelo qual você tem grande afeição não está envelhecendo. '
        'É magia? Alguma forma de infecção? '
        'Ele ainda conta como Personagem mortal, mas nunca morrerá de velhice.'),
    ],

    // ── 52 ─────────────────────────────────────────────────────────────────
    52: [
      PromptEntry(letter: 'a', text:
        'A beleza do amanhecer chama você. '
        'Crie um slot de Memória adicional dedicado à beleza, à natureza ou à paz.'),
      PromptEntry(letter: 'b', text:
        'Você fica tempo suficiente para ouvir o fim do canto de um pássaro matutino. '
        'Você é queimado pelo Sol. Crie uma Marca.'),
      PromptEntry(letter: 'c', text:
        'Estenda seus braços, sinta o calor. '
        'A luz atravessa suas pálpebras e você não é consumido pelo fogo. '
        'A luz solar (ou alguma outra condição ambiental) não mais lhe faz mal. '
        'Crie uma Habilidade sobre liberdade.'),
    ],

    // ── 53 ─────────────────────────────────────────────────────────────────
    53: [
      PromptEntry(letter: 'a', text:
        'Um Personagem mortal em quem você confiava, '
        'ou um de seus descendentes, lidera um grupo de caça. '
        'Que segredos compartilhados estão sendo usados contra você? '
        'Verifique uma Habilidade.'),
      PromptEntry(letter: 'b', text:
        'Você tem o Personagem problemático à sua mercê. '
        'Registre uma Experiência de perdão.'),
      PromptEntry(letter: 'c', text:
        'Eles o traem novamente e escapam. '
        'Perca um Recurso ou ganhe uma Marca desfigurante.'),
    ],

    // ── 54 ─────────────────────────────────────────────────────────────────
    54: [
      PromptEntry(letter: 'a', text:
        'Seu sotaque estranho e modos antigos sempre revelam você como forasteiro — '
        'zombado e enganado na melhor das hipóteses, odiado na pior. '
        'Sufoque esses traços inúteis convertendo uma Memória antiga '
        'em uma nova Habilidade para se misturar.'),
      PromptEntry(letter: 'b', text:
        'Suas antigas memórias estão mudando para refletir '
        'as atitudes de que você precisa no presente. '
        'Mude uma Memória para incorporar aspectos anacrônicos e contemporâneos. '
        'Não crie uma nova Experiência.'),
      PromptEntry(letter: 'c', text:
        'Descarte um Recurso que tem mais de cem anos.'),
    ],

    // ── 55 ─────────────────────────────────────────────────────────────────
    55: [
      PromptEntry(letter: 'a', text:
        'A introspecção intemporal se manifesta em atos criativos. '
        'Escolha uma Habilidade criativa baseada em uma Memória perdida.'),
      PromptEntry(letter: 'b', text:
        'Você se dedica a uma arte. '
        'Perca um Recurso mas recupere uma Memória perdida.'),
      PromptEntry(letter: 'c', text:
        'Você alcança fama por sua arte, mas deve permanecer nas sombras. '
        'Destrua um Recurso em frustração. Ganhe uma Habilidade.'),
    ],

    // ── 56 ─────────────────────────────────────────────────────────────────
    56: [
      PromptEntry(letter: 'a', text:
        'Você inicia uma construção fantástica que intriga os mortais ao redor. '
        'Dê apenas uma pista sobre seu propósito. '
        'Perca um Recurso e ganhe a Habilidade Visionário.'),
      PromptEntry(letter: 'b', text:
        'Mortais tentam impedir que você realize sua visão. '
        'Verifique uma Habilidade para perseverar. '
        'Que crime horrível você cometeu para proteger sua construção?'),
      PromptEntry(letter: 'c', text:
        'Você terminou sua construção. Por que fez isso? '
        'Tem alguma função? Muda o mundo?'),
    ],

    // ── 57 ─────────────────────────────────────────────────────────────────
    57: [
      PromptEntry(letter: 'a', text:
        'Seu conhecimento de coisas antigas se torna uma força. '
        'Com base em uma Habilidade verificada, '
        'que conhecimento você compartilha com os mortais contemporâneos? '
        'Verifique uma Habilidade. Crie um Recurso.'),
      PromptEntry(letter: 'b', text:
        'Que humanos buscam você por seu conhecimento? '
        'O que você lhes dá? O que você toma? '
        'Crie um Personagem mortal que é mais inteligente e capaz do que você. '
        'Ganhe um Recurso.'),
      PromptEntry(letter: 'c', text:
        'Você é levado ao local de um de seus crimes mais antigos. '
        'Quem o trouxe aqui? Por quê? Você sequer lembra? '
        'Verifique uma Habilidade. '
        'Se não tiver Memória deste crime, você será lembrado.'),
    ],

    // ── 58 ─────────────────────────────────────────────────────────────────
    58: [
      PromptEntry(letter: 'a', text:
        'A sociedade mudou. Como viajar se tornou mais fácil para você? '
        'Recupere quaisquer Recursos estacionários dos quais você ainda tenha uma Memória — '
        'eles são readicionados à sua lista de Recursos.'),
      PromptEntry(letter: 'b', text:
        'Que memórias são desenterradas ao vagar por esses lugares antigos? '
        'Recupere uma Memória perdida relacionada ao Recurso estacionário, '
        'ou ganhe um novo Recurso de tesouro que você havia ocultado aqui.'),
      PromptEntry(letter: 'c', text:
        'Que armadilha sombria foi preparada para você aqui? '
        'Perca um Recurso, ganhe uma Marca.'),
    ],

    // ── 59 ─────────────────────────────────────────────────────────────────
    59: [
      PromptEntry(letter: 'a', text:
        'Um mortal descobre os diários de um Personagem morto há muito tempo, '
        'ou seu próprio Diário perdido, e se aproxima de você. '
        'O que eles buscam? Ganhe uma Habilidade ou um Recurso. '
        'Crie um Personagem mortal.'),
      PromptEntry(letter: 'b', text:
        'O mortal lhe prejudica, envergonha ou expõe. '
        'Verifique uma Habilidade ao persegui-los inutilmente. '
        'Perca um Recurso.'),
      PromptEntry(letter: 'c', text:
        'A sede do mortal por conhecimento proibido resulta '
        'na liberação de um horror sobrenatural sobre o mundo. '
        'É uma monstruosidade gigantesca que eventualmente destruirá o mundo, '
        'ou um horror pessoal destinado a destruir você especificamente? '
        'Crie um Personagem imortal ou Personagens.'),
    ],

    // ── 60 ─────────────────────────────────────────────────────────────────
    60: [
      PromptEntry(letter: 'a', text:
        'Verifique uma Habilidade para evitar ser preso como criminoso. '
        'O que aconteceu? Quem foi preso em seu lugar? '
        'Crie um Personagem mortal se necessário.'),
      PromptEntry(letter: 'b', text:
        'Crie um Personagem mortal inocente. '
        'Ele foi executado por um crime que você cometeu. '
        'Em que passatempo você estava brincando na noite em que foi executado? '
        'Tome a Habilidade Não É da Minha Conta.'),
      PromptEntry(letter: 'c', text:
        'Uma classe inteira de pessoas é culpada pelos crimes que você cometeu. '
        'Tome a Habilidade Sempre Tenha um Bode Expiatório. '
        'Quem sofre em seu lugar? '
        'Crie um Personagem amigo que representa esse povo '
        'e é ignorante de sua cumplicidade. '
        'Crie outro Personagem em posição de autoridade; '
        'ele sabe que essas pessoas são inocentes, mas não se importa.'),
    ],

    // ── 61 ─────────────────────────────────────────────────────────────────
    61: [
      PromptEntry(letter: 'a', text:
        'Alguém lhe faz lembrar de um Personagem amado morto há muito. '
        'Verifique uma Habilidade para cultivar a sua aquintância. '
        'Crie um Personagem mortal.'),
      PromptEntry(letter: 'b', text:
        'Você frequentemente confunde mortais vivos com um Personagem morto. '
        'Tome a Marca Eu Vejo [nome do Personagem morto] em Todo Lugar.'),
      PromptEntry(letter: 'c', text:
        'Seu corpo é antigo. Uma Marca se torna debilitante. '
        'Você deve buscar assistência mortal. '
        'Crie um Personagem mortal especialmente capaz de ajudá-lo.'),
    ],

    // ── 62 ─────────────────────────────────────────────────────────────────
    62: [
      PromptEntry(letter: 'a', text:
        'Você percebe que algum tabu ou limitação antiga '
        'em que acreditava há muito não se aplica mais. '
        'Que circunstâncias provocaram essa descoberta? '
        'Como isso torna sua existência mais satisfatória? '
        'Mude uma Habilidade verificada ou não verificada de forma relevante.'),
      PromptEntry(letter: 'b', text:
        'Você descobre um ponto de fraqueza onde antes era forte. '
        'O que as eras tomaram de você? O que causa essa condição? '
        'Perca uma Habilidade verificada.'),
      PromptEntry(letter: 'c', text:
        'Você sofre uma lesão que o incapacita. '
        'Abandonado, você se recuperaria, mas pessoas prestativas '
        'o levam às pressas para um hospital. '
        'Lá você acorda e percebe que é conhecido. '
        'Crie um Personagem: um profissional médico mortal horrorizado '
        'que sabe exatamente o que você é.'),
    ],

    // ── 63 ─────────────────────────────────────────────────────────────────
    63: [
      PromptEntry(letter: 'a', text:
        'Como você provê para suas necessidades banais e materiais? '
        'Registre uma Experiência sobre a vez em que isso deu errado. '
        'Verifique uma Habilidade.'),
      PromptEntry(letter: 'b', text:
        'Como você evita o olhar do governo? '
        'Crie uma Habilidade baseada em uma Memória.'),
      PromptEntry(letter: 'c', text:
        'Como você tenta se iludir pensando que presta um serviço valioso à sociedade? '
        'Tome a Habilidade Parasita.'),
    ],

    // ── 64 ─────────────────────────────────────────────────────────────────
    64: [
      PromptEntry(letter: 'a', text:
        'Vastos números de humanos estão migrando pelo mundo. '
        'Que grupo se torna fácil de se alimentar? '
        'Como você capitaliza em sua vulnerabilidade? '
        'Crie um Recurso.'),
      PromptEntry(letter: 'b', text:
        'Você manipula os líderes da sociedade para tornar '
        'um grupo de humanos ainda mais vulnerável à sua alimentação vampírica. '
        'Que sistema você constrói em torno de vitimizar essas pessoas? '
        'Verifique uma Habilidade, crie uma Habilidade relevante a partir de uma Memória. '
        'Crie um Personagem que é central entre os que resistem às suas maquinações.'),
      PromptEntry(letter: 'c', text:
        'A sociedade entra em colapso em escala global '
        'e não se recuperará por séculos. '
        'Milhões passam fome, governos se dissolvem, há assassinatos nas ruas '
        'enquanto cidades queimam. '
        'Como você aproveita o caos? Verifique uma Habilidade. '
        'Crie dois novos Recursos. Crie uma Habilidade. '
        'Que Personagem sobe a uma posição de liderança global nesses tempos horríveis?'),
    ],

    // ── 65 ─────────────────────────────────────────────────────────────────
    65: [
      PromptEntry(letter: 'a', text:
        'Uma posse acaba por ter valor financeiro como antiguidade. '
        'Troque seu Recurso mais antigo por dois Recursos contemporâneos.'),
      PromptEntry(letter: 'b', text:
        'Você experimenta arrependimento intenso por um Recurso '
        'que deu embora ou perdeu. '
        'Faça qualquer coisa para recuperá-lo. '
        'Perca dois Recursos ou verifique duas Habilidades '
        'e recupere um Recurso perdido.'),
      PromptEntry(letter: 'c', text:
        'Os objetos são transitórios. Tudo é nada. '
        'Jogue fora seu Recurso mais antigo ou mais precioso.'),
    ],

    // ── 66 ─────────────────────────────────────────────────────────────────
    66: [
      PromptEntry(letter: 'a', text:
        'Seu conhecimento está desatualizado. '
        'Perca uma Habilidade não verificada que agora é inútil.'),
      PromptEntry(letter: 'b', text:
        'Seu conceito de valor está desatualizado. '
        'Perca um Recurso.'),
      PromptEntry(letter: 'c', text:
        'Você é tão antigo que não parece mais com as pessoas de hoje. '
        'Crie uma Marca que reflita isso. '
        'Como você vem a perceber que seu próprio corpo não se encaixa mais?'),
    ],

    // ── 67 ─────────────────────────────────────────────────────────────────
    67: [
      PromptEntry(letter: 'a', text:
        'A própria linguagem deixa você para trás. '
        'As pessoas discutem conceitos que você não consegue compreender '
        'usando ferramentas que você não entende. '
        'Como esse problema se manifesta dramaticamente? '
        'Crie um Personagem que vai lhe ensinar uma Habilidade '
        'para ajudá-lo a compensar essa desvantagem.'),
      PromptEntry(letter: 'b', text:
        'Novas formas de comunicação oferecem novas formas de caçar. '
        'Modifique uma Memória antiga para incluir um uso anacrônico '
        'deste tipo de tecnologia de comunicação contemporânea. '
        'Verifique uma Habilidade, crie uma Habilidade.'),
      PromptEntry(letter: 'c', text:
        'A linguagem cresceu para algo além de sua compreensão. '
        'Você pode invocar padrões fonêmicos aos quais os mortais reagirão de certas formas, '
        'mas você não pode mais compartilhar pensamentos reais, sentimentos ou ideias abstratas. '
        'Crie uma Habilidade que expresse isso.'),
    ],

    // ── 68 ─────────────────────────────────────────────────────────────────
    68: [
      PromptEntry(letter: 'a', text:
        'Uma antiguidade veio à tona que está diretamente ligada à sua vida mortal. '
        'Verifique uma Habilidade ou perca um Recurso '
        'e ganhe a antiguidade como Recurso, '
        'depois recupere uma de suas Memórias mais antigas. '
        'Registre uma Experiência sobre a aquisição da antiguidade.'),
      PromptEntry(letter: 'b', text:
        'Por causa desta antiguidade, alguém começou a caçá-lo. '
        'Crie um Personagem mortal. '
        'Como eles quase o expõem? '
        'Verifique uma Habilidade ou perca um Recurso.'),
      PromptEntry(letter: 'c', text:
        'O Personagem mortal caçador o encurrala. '
        'Você se torna a encarnação de uma de suas Habilidades verificadas para derrotá-lo. '
        'Tome uma Marca.'),
    ],

    // ── 69 ─────────────────────────────────────────────────────────────────
    69: [
      PromptEntry(letter: 'a', text:
        'Você se une a um antigo Personagem inimigo por seu passado compartilhado, '
        'encontrando nele algo mais compreensível do que este mundo moderno. '
        'Verifique uma Habilidade. Vocês se tornam amigos. '
        'Compartilhe um Recurso e ganhe um Recurso que é compartilhado com você.'),
      PromptEntry(letter: 'b', text:
        'Você e seu amigo se retiram para um lugar oculto. '
        'Lá vocês compartilham prazer real pela primeira vez em séculos. '
        'Crie uma Habilidade sobre amor e segurança.'),
      PromptEntry(letter: 'c', text:
        'Você e seu amigo concebem um plano fantástico e o concretizam. '
        'Verifique uma Habilidade. O que é? '
        'Vocês conquistam o mundo? Ressuscitam os mortos? '
        'Você pode encerrar o jogo agora, se apropriado.'),
    ],

    // ── 70 ─────────────────────────────────────────────────────────────────
    70: [
      PromptEntry(letter: 'a', text:
        'Os mortais são cruéis e agem de formas além de sua compreensão. '
        'Como você foi zombado ou vitimizado? '
        'Por que sua resposta foi ineficaz e custosa? '
        'Verifique uma Habilidade.'),
      PromptEntry(letter: 'b', text:
        'Uma Memória importante é contaminada por sua exposição '
        'aos truques psicológicos da sociedade contemporânea. '
        'Modifique uma Memória para torná-la menos especial. '
        'Perca uma Habilidade não verificada antissocial.'),
      PromptEntry(letter: 'c', text:
        'Perca uma Memória. '
        'Registre uma Experiência movida por um desejo de itens de prestígio contemporâneos. '
        'Perca dois Recursos, ganhe um Recurso de prestígio.'),
    ],

    // ── 71 ─────────────────────────────────────────────────────────────────
    71: [
      PromptEntry(letter: 'a', text:
        'Um Personagem imortal foi destruído por mortais. '
        'Como você ficou sabendo? O que você perdeu? '
        'Crie uma Habilidade baseada em uma Memória. '
        'Crie um Personagem imortal se necessário.'),
      PromptEntry(letter: 'b', text:
        'Como você foi involuntariamente responsável por essa morte? '
        'Que benefício menor você obteve? '
        'Ganhe um Recurso.'),
      PromptEntry(letter: 'c', text:
        'Crie uma Experiência falsa sobre um Personagem imortal, '
        'que ajuda você a fazer as pazes com suas memórias deles.'),
    ],

    // ════════════════════════════════════════════════════════════════════════
    // PROMPTS DE FIM DE JOGO (72–80) — Apenas variante 'a'
    // O jogo encerra imediatamente ao cair em qualquer um destes.
    // ════════════════════════════════════════════════════════════════════════

    // ── 72 ─────────────────────────────────────────────────────────────────
    72: [
      PromptEntry(letter: 'a', text:
        'Você é pego ao ar livre e destruído. '
        'O que aconteceu? '
        'O jogo acabou.'),
    ],

    // ── 73 ─────────────────────────────────────────────────────────────────
    73: [
      PromptEntry(letter: 'a', text:
        'Você alcança uma posição de estabilidade absoluta '
        'que poderia sustentá-lo, imutável, até o Sol morrer. '
        'O que isso significa? '
        'O jogo acabou.'),
    ],

    // ── 74 ─────────────────────────────────────────────────────────────────
    74: [
      PromptEntry(letter: 'a', text:
        'Você está fisicamente preso em um lugar '
        'do qual nunca será resgatado. '
        'Em que você pensa pelos primeiros mil anos? '
        'O jogo acabou.'),
    ],

    // ── 75 ─────────────────────────────────────────────────────────────────
    75: [
      PromptEntry(letter: 'a', text:
        'Um velho amigo ou inimigo o assassina enquanto dorme. '
        'O que você vê naqueles segundos entre o sonho e a não-existência? '
        'O jogo acabou.'),
    ],

    // ── 76 ─────────────────────────────────────────────────────────────────
    76: [
      PromptEntry(letter: 'a', text:
        'Um governo o captura, sabendo o que você é. '
        'O que fazem com você? '
        'O jogo acabou.'),
    ],

    // ── 77 ─────────────────────────────────────────────────────────────────
    77: [
      PromptEntry(letter: 'a', text:
        'Seu corpo finalmente se desgasta. '
        'Você não consegue mais realizar seus padrões de alimentação. '
        'O que acontece? '
        'O jogo acabou.'),
    ],

    // ── 78 ─────────────────────────────────────────────────────────────────
    78: [
      PromptEntry(letter: 'a', text:
        'Criaturas como você tomaram o controle da Terra. '
        'Qual é a sua posição neste novo mundo? '
        'O jogo acabou.'),
    ],

    // ── 79 ─────────────────────────────────────────────────────────────────
    79: [
      PromptEntry(letter: 'a', text:
        'Você descobre uma forma de se tornar mortal. '
        'Você aceita? Como isso vai dar errado? '
        'O jogo acabou.'),
    ],

    // ── 80 ─────────────────────────────────────────────────────────────────
    80: [
      PromptEntry(letter: 'a', text:
        'Você se traduz para um plano superior. '
        'O que isso significa? '
        'O jogo acabou.'),
    ],
  };

  // ════════════════════════════════════════════════════════════════════════
  // MÉTODOS AUXILIARES
  // ════════════════════════════════════════════════════════════════════════

  /// Retorna a próxima entrada de um prompt dado quais letras já foram visitadas.
  /// Retorna null se todas as entradas já foram resolvidas (deve pular para o próximo).
  static PromptEntry? getNextEntry(int promptNumber, List<String> visitedLetters) {
    final entries = prompts[promptNumber];
    if (entries == null) return null;

    for (final entry in entries) {
      if (!visitedLetters.contains(entry.letter)) {
        return entry;
      }
    }
    return null; // Todas as entradas foram usadas
  }

  /// Retorna a entrada de um prompt por número e letra específicos.
  static PromptEntry? getEntry(int promptNumber, String letter) {
    final entries = prompts[promptNumber];
    if (entries == null) return null;
    try {
      return entries.firstWhere((e) => e.letter == letter);
    } catch (_) {
      return null;
    }
  }

  /// Verifica se um prompt é um prompt de fim de jogo (72–80).
  static bool isEndingPrompt(int promptNumber) {
    return promptNumber >= firstEndingPrompt && promptNumber <= maxPromptNumber;
  }

  /// Verifica se todas as entradas de um prompt já foram visitadas.
  static bool allEntriesVisited(int promptNumber, List<String> visitedLetters) {
    return getNextEntry(promptNumber, visitedLetters) == null;
  }

  /// Retorna todas as letras disponíveis para um prompt.
  static List<String> availableLetters(int promptNumber) {
    return prompts[promptNumber]?.map((e) => e.letter).toList() ?? [];
  }

  /// Retorna a letra da variante baseada em quantas vezes o prompt foi visitado.
  /// Equivalente ao método getVariant do GameEngine.
  static String variantForVisitCount(int promptNumber, int visitCount) {
    final entries = prompts[promptNumber];
    if (entries == null || entries.isEmpty) return 'a';
    final index = visitCount % entries.length;
    return entries[index].letter;
  }
}