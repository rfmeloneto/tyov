
/// Classe que representa uma entrada de Prompt (a, b, ou c).
class PromptEntry {
  final String letter;
  final String text;
  final bool isEnding; // true para prompts 72-80 que encerram o jogo

  const PromptEntry({
    required this.letter,
    required this.text,
    this.isEnding = false,
  });
}

/// Repositório de todos os Prompts do jogo Thousand Year Old Vampire.
/// Navegação: d10 - d6 = movimento. Entradas a, b, c para visitas repetidas.
class GameConstants {
  static const int maxMemories = 5;
  static const int maxExperiencesPerMemory = 3;
  static const int maxDiaryMemories = 4;
  static const int maxPromptNumber = 80;

  static final Map<int, List<PromptEntry>> prompts = {
    1: [
      const PromptEntry(letter: 'a', text: 'Na sua fome de sangue, você destrói alguém próximo. Mate um Personagem mortal. Crie um mortal se não houver nenhum disponível. Adquira a Skill Bloodthirsty.'),
      const PromptEntry(letter: 'b', text: 'Você é dominado pelo pânico e mutila alguém próximo, transformando-o acidentalmente em um monstro como você. Converta um Personagem mortal amado em um inimigo imortal. Adquira a Skill Ashamed.'),
      const PromptEntry(letter: 'c', text: 'Você é capturado e escravizado por uma entidade sobrenatural poderosa e maligna. Crie um Personagem imortal. Como você eventualmente escapa de sua servidão? Check uma Skill e adquira a Skill Humans are Cattle. Risque todos os Personagens mortais, pois cem anos se passaram. Adquira um Resource que você usou para o mal enquanto servia seu antigo mestre.'),
    ],
    2: [
      const PromptEntry(letter: 'a', text: 'Horrorizado com sua nova natureza, você se retira da sociedade. Onde você se esconde? Como se alimenta? Crie um Resource estacionário que o abrigue.'),
      const PromptEntry(letter: 'b', text: 'Você reinventa sua existência em torno do isolamento de seu esconderijo. Começa a trabalhar de forma artística, transformando seu ambiente. Como passa a apreciar beleza ou artesanato de uma nova forma? Crie uma Skill baseada em uma Memory.'),
      const PromptEntry(letter: 'c', text: 'Seu esconderijo é destruído por mortais. Que passos você havia tomado para garantir sua sobrevivência? Que vingança você inflige aos seus perseguidores? Degrade um Resource em ruínas. Adquira a Skill Vile Acts.'),
    ],
    3: [
      const PromptEntry(letter: 'a', text: 'Um ente querido descobre sua condição e trabalha para ajudá-lo. Crie um Resource que represente sua assistência. Crie um Personagem mortal se não houver nenhum disponível.'),
      const PromptEntry(letter: 'b', text: 'Você manipula este mortal a cometer atos atrozes em seu nome. O que faz quando ele hesita nessas tarefas horríveis? Adquira a Skill Humans are Tools.'),
      const PromptEntry(letter: 'c', text: 'Ao final da vida do mortal, você o converte em uma máquina de carne sem mente, uma coisa imortal da qual se alimenta. Que arrependimentos você tem? Mude o Personagem para um Resource. Check uma Skill.'),
    ],
    4: [
      const PromptEntry(letter: 'a', text: 'Você é exposto e foge para uma região vizinha. Perca quaisquer Resources estacionários. Check uma Skill. Um mortal foge com você. Que novo nome você adota entre esses estranhos?'),
      const PromptEntry(letter: 'b', text: 'Você é adotado por um culto estranho que o acolhe apesar (ou por causa) de sua origem estrangeira. Check uma Skill e crie um Resource, O Culto Secreto. Como eles o encontraram? Que vil cerimônia de iniciação você passa? Eles sabem o que você é?'),
      const PromptEntry(letter: 'c', text: 'O Culto Secreto, sem seu conhecimento, realiza uma cerimônia sombria que transforma um Personagem mortal em uma coisa horrível, alienígena e imortal. Converta um Personagem mortal em um inimigo imortal. Quais objetivos alienígenas esse novo imortal persegue? O Culto o manipulou para ajudar nessa criação? Como isso muda seu relacionamento com o Culto?'),
    ],
    5: [
      const PromptEntry(letter: 'a', text: 'Você assassina alguém que ama ou respeita em vez de deixar que o exponham. Mate um Personagem. Check uma Skill. Se não tiver Personagens vivos, mate ninguém e crie um Personagem mortal amado que você traiu.'),
      const PromptEntry(letter: 'b', text: 'Um Personagem que você vitimou vem até você em um sonho. Eles o amaldiçoam ou perdoam? Receba uma Mark.'),
      const PromptEntry(letter: 'c', text: 'O amor escondido em sua alma o impulsiona em uma busca tola por absolvição de alguma grande culpa. Que erro você tentou corrigir? Como falha e piora tudo muito, muito mais? Perca um Resource. Check uma Skill.'),
    ],
    6: [
      const PromptEntry(letter: 'a', text: 'Um Personagem mortal começa a servi-lo. Quem é ele? Por que é atraído por você? Crie um novo Personagem mortal.'),
      const PromptEntry(letter: 'b', text: 'Um Personagem mortal confiável o trai de forma surpreendente. Perca um Resource. Por que fizeram isso? Por que você os perdoa?'),
      const PromptEntry(letter: 'c', text: 'Um Personagem mortal se sacrifica para salvá-lo. Check uma Skill. Ganhe uma Skill relevante ao amor ou confiança.'),
    ],
    7: [
      const PromptEntry(letter: 'a', text: 'Seu corpo manifesta uma característica relacionada ao vampiro que o criou. Como você se torna mais parecido com eles? Crie uma Skill que reflita isso.'),
      const PromptEntry(letter: 'b', text: 'As pessoas veem um horror em você que você não consegue perceber. Que Mark você possui que não conhece? Crie uma Mark e um mortal suspeito que a viu. Que nome as pessoas lhe dão pelas costas?'),
      const PromptEntry(letter: 'c', text: 'Através de trabalho sombrio com ferro e fogo, você remove uma Mark. Registre uma Experience de dor e sangue. De quem você culpa? Você pode remover uma Mark ou substituí-la por algo pior.'),
    ],
    8: [
      const PromptEntry(letter: 'a', text: 'Você é reconhecido por outra criatura como você. Crie um Personagem imortal, perca um Resource e ganhe uma Skill. O que você perdeu para eles?'),
      const PromptEntry(letter: 'b', text: 'Você ganha vantagem sobre um Personagem imortal. O que você tira deles? O que aprende? Converta uma Memory em uma Skill; risque essa Memory. Ganhe um Resource misterioso.'),
      const PromptEntry(letter: 'c', text: 'Um Personagem que você irritou tem aliados poderosos. Crie um novo Personagem imortal inimigo que é o rosto deste grupo misterioso que o persegue. Check uma Skill para escapar de seu alcance. Adquira a Skill Time to Leave. Mova-se para uma região distante e perca quaisquer Resources estacionários. Tome um novo nome.'),
    ],
    9: [
      const PromptEntry(letter: 'a', text: 'Você desenvolve um sistema para se alimentar. Qual é? O que acontece com aqueles que morrem? Crie uma Skill que reflita isso.'),
      const PromptEntry(letter: 'b', text: 'Você não apenas bebe o sangue deles, mas também lucra financeiramente com suas vítimas! Como você organiza isso? Que atrocidade comete para proteger esse sistema? Check uma Skill, crie um Resource.'),
      const PromptEntry(letter: 'c', text: 'Outro Personagem usurpa seu sistema de alimentação e o melhora. Você rasteja de volta para seu deposto, implorando para ser readmitido? Se sim, ganhe a Skill Belly on the Ground. Se em vez disso construir um novo sistema do zero, check duas Skills e ganhe um Resource.'),
    ],
    10: [
      const PromptEntry(letter: 'a', text: 'As estrelas giram acima de você na noite. As estações são um borrão. Você é como um autômato, inconsciente da passagem de décadas. Um século passa. Risque uma Memory. Risque todos os Personagens mortais.'),
      const PromptEntry(letter: 'b', text: 'Um artefato potente, religioso ou mágico ou tecnológico, cai em suas mãos. Com ele, você pode refazer o mundo. O que é essa coisa? Quem a procura? Crie um Personagem mortal. Adicione o item como um Resource. Se ainda o tiver quando alcançar qualquer resultado de fim de jogo, você pode reescrever o final como desejar. Deve perder este item primeiro se perder Resources em um encontro com um Personagem imortal.'),
      const PromptEntry(letter: 'c', text: 'Enquanto brinca com o artefato, você acidentalmente traz o fim dos tempos. Demônios se erguem, anjos caem, espíritos se manifestam. Populações humanas são recrutadas em uma guerra que durará séculos e decidirá o destino do cosmos. Crie um Personagem ou Resource que represente a manifestação de um conflito sobrenatural. Crie dois Personagens imortais alinhados com cada lado do conflito que agora estão interessados em seu Vampiro.'),
    ],
    11: [
      const PromptEntry(letter: 'a', text: 'Como você encontra alívio da fome voraz dentro de você? Você pode perder uma Skill checkada ou unchecked.'),
      const PromptEntry(letter: 'b', text: 'Você descobre um foco interno que lhe permite manter o controle de seu eu vampiro. Perca uma Memory violenta e adquira a Skill I Control the Beast e reescreva qualquer Skill unchecked como algo novo. Que novo nome você toma para se distanciar do que um dia foi? Como o nome é simbólico?'),
      const PromptEntry(letter: 'c', text: 'Seu controle se quebra. Você babuja e mata e se deleita no sangue. Você é sua fome. Quais foram as últimas palavras de seu Personagem amigo mais próximo, mortal ou imortal, enquanto você banquetava sobre ele? Mude uma Memory amada para uma mentira em que você assassina para se proteger. Crie uma Skill que invoque o nome de um Personagem morto de forma zombeteira.'),
    ],
    12: [
      const PromptEntry(letter: 'a', text: 'Novas leis ou costumes sociais tornam mais difícil para você se esconder entre a população. Como você é quase pego e destruído? Check uma Skill. Crie uma Skill. Crie um mortal criminoso que o auxilia.'),
      const PromptEntry(letter: 'b', text: 'Trabalhando através de gerações, você muda as leis da sociedade a seu favor. Como você dobra líderes à sua vontade? O que você muda? Crie um Resource.'),
      const PromptEntry(letter: 'c', text: 'Um protegido mortal o supera. Eles são mais inteligentes, mais cruéis e mais capazes do que você jamais poderá ser. Eles o trancam em um calabouço — para que propósito o usam? Crie um Personagem mortal perverso.'),
    ],
    13: [
      const PromptEntry(letter: 'a', text: 'Gerações da mesma família o servem. Esta linhagem começa de qualquer Personagem mortal vivo, ou dos descendentes de um Personagem mortal morto. Que rituais bizarros eles ligam à sua servidão? Perca um Resource e crie um Resource Servitor of the Lineage.'),
      const PromptEntry(letter: 'b', text: 'Seus servos são numerosos, entusiasmados e às vezes inúteis. Crie uma Skill baseada em uma Memory, esta é a Skill que você usa para controlá-los.'),
      const PromptEntry(letter: 'c', text: 'Seus servos lhe trazem um presente que você não quer. Crie um Resource problemático.'),
    ],
    14: [
      const PromptEntry(letter: 'a', text: 'Um Personagem inimigo usa um Resource perdido para virar seus poucos amigos contra você. Check três Skills para recuperar o Resource, ou check uma Skill para sobreviver por pouco. Qual ex-amigo você matou? Para onde foge?'),
      const PromptEntry(letter: 'b', text: 'Você nasceu em uma época e lugar muito diferentes daquele em que se encontra agora. Que valores você deve deixar de lado para sobreviver neste mundo estranho? Crie uma Skill contemporânea apropriada baseada em sua Memory mais recente. Que novo nome você adotou recentemente?'),
      const PromptEntry(letter: 'c', text: 'Como você ascende a uma posição de liderança neste lugar? Que vizinhos ou populações você subjuga através de guerra e violência? Ganhe um Resource que tirou de alguém que não queria nada além de paz.'),
    ],
    15: [
      const PromptEntry(letter: 'a', text: 'Enquanto viaja, você entra em conflito com outro imortal. Ganhe uma Mark. Quem são eles? Que truque você jogou sobre eles? Crie um novo Personagem imortal.'),
      const PromptEntry(letter: 'b', text: 'Um imortal prova ser muito mais do que aparenta. Check uma Skill ou então perca um Resource ou Memory. Ganhe um Resource ou Skill.'),
      const PromptEntry(letter: 'c', text: 'Como a sociedade humana muda drasticamente devido à intromissão de imortais como você? Quem se beneficia? Que Resource você perde? Ganhe um Resource, Skill ou Mark.'),
    ],
    16: [
      const PromptEntry(letter: 'a', text: 'Alguns mortais se uniram para caçá-lo, bem armados e sábios aos seus truques. Como você os derrota ou evade? Crie um caçador mortal relacionado a uma de suas Skills checkadas. Check uma Skill.'),
      const PromptEntry(letter: 'b', text: 'Os caçadores são persistentes, capazes e bem informados. Eles sabem coisas sobre você que você não sabe. Crie uma Mark que é revelada em um confronto. Você é forçado a se esconder em um ermo desabitado. Perca quaisquer Resources estacionários. Aprenda uma nova Skill relacionada a esta região desolada. Que novo nome lhe vem na solidão?'),
      const PromptEntry(letter: 'c', text: 'Retornando à civilização você inflige uma terrível vingança sobre os descendentes indefesos de seus perseguidores. Canções serão cantadas de seu sofrimento por mil anos. Historiadores a usarão como referência para o mal. Crie um Personagem mortal que era inocente e bom até você exigir seu tributo. Não escreva os atos que cometeu contra essas pessoas.'),
    ],
    17: [
      const PromptEntry(letter: 'a', text: 'Você comete um assassinato desprezível, mas não para se alimentar. Por quê? Check uma Skill. Remova um Personagem mortal, se desejar.'),
      const PromptEntry(letter: 'b', text: 'Você é perseguido por seu crime. Check uma Skill, perca um Resource. Confesse seu crime a qualquer Personagem. Converta um inimigo em amigo ou um amigo em inimigo. Se precisar criar um Personagem, vocês se tornam amantes.'),
      const PromptEntry(letter: 'c', text: 'Você luta um duelo com um Personagem amado, crie um se não tiver nenhum. Check uma Skill violenta ou Resource apropriado e vença matando-o, ou ganhe uma Mark e fuja para outra terra.'),
    ],
    18: [
      const PromptEntry(letter: 'a', text: 'Você se alimentou por tempo demais em um lugar, destruindo uma comunidade ou grupo social. Quem eram eles? Como morreu o último membro da comunidade? Ganhe um Resource saqueado, perca um Resource.'),
      const PromptEntry(letter: 'b', text: 'Um pária da comunidade sobreviveu e jura vingança sobre você. Como você o conhecia? Como ele soube pegá-lo em seu momento mais vulnerável? Crie um Personagem mortal obcecado com sua destruição.'),
      const PromptEntry(letter: 'c', text: 'Você é perseguido para fora da terra. Perca quaisquer Resources estacionários. Check uma Skill para escapar, duas para destruir seu perseguidor, três para fazer as pazes.'),
    ],
    19: [
      const PromptEntry(letter: 'a', text: 'Dois Personagens amigos se envolvem em um conflito interno. Envolva-se e check uma Skill. Crie até dois Personagens, se necessário. Como você lucra? Ganhe um Resource.'),
      const PromptEntry(letter: 'b', text: 'Você conspira enquanto seus amigos guerreiam entre si. Manipule o conflito para destruir qualquer Personagem.'),
      const PromptEntry(letter: 'c', text: 'Tanta luta, tanto sangue. Agindo como pacificador você tenta acabar com o conflito entre ex-amigos, mas ambos se viram contra você. Perca um Resource. Ganhe uma Mark.'),
    ],
    20: [
      const PromptEntry(letter: 'a', text: 'Há uma grande mudança na forma como a sociedade move bens. Como isso funciona a seu favor? Check uma Skill. Crie uma Skill baseada em uma Memory.'),
      const PromptEntry(letter: 'b', text: 'Seu estado vampírico permite manipular pessoas através de gerações, usando-as para sua própria vantagem. Crie um Resource estacionário e um Resource ostentoso que simbolize riqueza e poder.'),
      const PromptEntry(letter: 'c', text: 'Viver de investimentos e aluguéis o torna preguiçoso e embotado em sua caça. Check uma Skill cruel ou gananciosa, perca uma Skill checkada relacionada a criatividade ou esforço. Ganhe um Resource estacionário que você não ganhou de verdade.'),
    ],
    21: [
      const PromptEntry(letter: 'a', text: 'Você fica preso do lado de fora quando o sol nasce e se abriga em um lugar onde não deveria estar. Uma criança o descobre e faz amizade com você. Crie um Personagem mortal criança e registre uma Experience humanizante.'),
      const PromptEntry(letter: 'b', text: 'A criança o ensina a apreciar o mundo novamente. Você vê pequenas coisas, você sorri. Crie uma Skill baseada em uma Memory agradável.'),
      const PromptEntry(letter: 'c', text: 'Décadas passam. A criança morreu de velhice. Você está em seu túmulo. O que mais você poderia ter feito para tornar a vida dela melhor? Como você a traiu? Risque esse Personagem com grande cerimônia.'),
    ],
    22: [
      const PromptEntry(letter: 'a', text: 'Crie um Personagem mortal. Você o moldou desde a infância para ser exatamente o que você quer. Perca um Resource.'),
      const PromptEntry(letter: 'b', text: 'Crie um Personagem mortal. Você o moldou desde a infância para ser exatamente o que você quer. Perca um Resource.'),
      const PromptEntry(letter: 'c', text: 'Você se torna um solitário enraizado no presente, manipulando cem fios para se manter alimentado e seguro. Perca um slot de Memory permanentemente. Adquira a Skill Feral Cunning.'),
    ],
    23: [
      const PromptEntry(letter: 'a', text: 'Você domina uma nova ciência estranha ou campo de conhecimento. Como sua natureza vampírica lhe dá uma visão especial nesses estudos? Crie uma Skill apropriada baseada em uma Memory.'),
      const PromptEntry(letter: 'b', text: 'Você inicia uma longa correspondência e se apaixona. Crie um Personagem mortal. Vá até ele abrindo mão de um Resource, ou sufoque o amor e perca uma Memory.'),
      const PromptEntry(letter: 'c', text: 'Seu amor mortal morre através das maquinações de outro Personagem a menos que você check uma Skill. Se salvá-lo, ele morrerá de doença, ou acidente, ou velhice. De qualquer forma, você guarda uma lembrança. Crie um Resource.'),
    ],
    24: [
      const PromptEntry(letter: 'a', text: 'Você é forçado a adotar um novo nome. Por quê?'),
      const PromptEntry(letter: 'b', text: 'Apague a primeira sentença de quaisquer duas Memories. Você não tem certeza do porquê. Não crie uma Experience sobre isso.'),
      const PromptEntry(letter: 'c', text: 'Um lugar é como outro para você, e você simplesmente para de voltar para casa. Perca um Resource estacionário. Para onde você vagueia?'),
    ],
    25: [
      const PromptEntry(letter: 'a', text: 'Seus métodos para adquirir vítimas não são mais eficazes. O que mudou? Perca um Resource e crie uma Skill que descreva suas novas técnicas de alimentação.'),
      const PromptEntry(letter: 'b', text: 'Que trabalhos físicos são necessários para utilizar este método? Crie uma Skill simples e prática e risque uma Memory.'),
      const PromptEntry(letter: 'c', text: 'Um Personagem mortal descobre seu sistema de alimentação. Que argumento convincente eles usam para fazê-lo abandoná-lo? Check uma Skill.'),
    ],
    26: [
      const PromptEntry(letter: 'a', text: 'Você acidentalmente cria um vampiro através de alimentação descuidada. Crie um Personagem imortal de um Personagem mortal existente. Por que você não o destrói? Check uma Skill.'),
      const PromptEntry(letter: 'b', text: 'Este Personagem imortal espreita nas bordas de sua existência. Eles se tornam a personificação de uma de suas Skills checkadas mais desagradáveis. Como eles agem quando seus caminhos se cruzam? Que presente perturbador eles lhe dão? Crie um Resource.'),
      const PromptEntry(letter: 'c', text: 'Este Personagem imortal cai nas mãos de mortais, colocando indiretamente sua existência em perigo. Salve-os checkando três Skills. Perca três Resources se não salvá-los. Se não puder perder todos os três Resources, perca quantos puder e fuja para uma nova terra. De agora em diante todos os humanos sabem que vampiros são reais.'),
    ],
    27: [
      const PromptEntry(letter: 'a', text: 'Guerras rageiam por toda a região em que reside. Você se retira para um esconderijo oculto, esperando que passem. Perca um Resource.'),
      const PromptEntry(letter: 'b', text: 'Seus modos secretivos resultam em você ser preso como espião. Check uma Skill para escapar ou perca um Resource e ganhe uma Mark dos experimentos realizados sobre você. De qualquer forma, crie um mortal que chefia uma organização bem financiada que coloca criaturas como você em perigo.'),
      const PromptEntry(letter: 'c', text: 'Você se torna um espião, traindo a terra que chama de lar. Ganhe dois Resources. Check uma Skill, ganhe uma Skill, desmarque uma Skill antiga e surpreendente. Qual Personagem sofre e morre por causa de suas ações?'),
    ],
    28: [
      const PromptEntry(letter: 'a', text: 'Um Personagem mortal morto há muito tempo retorna. O que eles querem de você? Como sobreviveram à morte? Você só os reconhece se ainda tiver uma Memory relacionada. Check uma Skill.'),
      const PromptEntry(letter: 'b', text: 'Que perigo eles trazem sobre você? Crie um novo Personagem inimigo, mortal ou imortal. Check uma Skill ou perca um Resource.'),
      const PromptEntry(letter: 'c', text: 'Você é caçado sem descanso por seres sobrenaturais potentes. Descreva os métodos que desenvolve para evitar detecção. Perca uma Memory para ganhar uma Skill ou Resource, ou não perca uma Memory e crie um servo mortal.'),
    ],
    29: [
      const PromptEntry(letter: 'a', text: 'Você é exposto como um monstro e foge para uma terra distante. Perca quaisquer Resources estacionários. Você não conhece a língua deste novo lugar. Como supera este obstáculo? Que novo nome você toma?'),
      const PromptEntry(letter: 'b', text: 'Você se disfarça com uma personalidade inteiramente nova. Pegue uma Memory antiga e modifique-a para torná-la contemporânea e banal. Crie uma Skill baseada em se misturar.'),
      const PromptEntry(letter: 'c', text: 'Você se perde em sua personalidade assumida. Perca suas Memories mais antiga e mais recente. Jogue fora seu Diário. Crie uma Skill e Resource ligados à sua nova vida.'),
    ],
    30: [
      const PromptEntry(letter: 'a', text: 'Que costumes sociais você esqueceu? Perca uma Skill checkada.'),
      const PromptEntry(letter: 'b', text: 'Você sente um amor proibido pelas convenções dos mortais ao seu redor. Crie um novo Personagem. Perca um Resource.'),
      const PromptEntry(letter: 'c', text: 'Você se reinventa e como se relaciona com o mundo. Desmarque uma Skill.'),
    ],
    31: [
      const PromptEntry(letter: 'a', text: 'Você cai em um sono profundo por cem anos. Risque quaisquer Personagens mortais.'),
      const PromptEntry(letter: 'b', text: 'Você reconhece o descendente de um Personagem mortal morto que aparece em uma de suas Memories e sente-se compelido a conhecê-lo. Como você compartilha conhecimento sobre seu ancestral sem revelar sua natureza monstruosa? Como esta conversa é estranha? Ganhe uma Skill contemporânea e inesperada. Crie um Personagem mortal, um novo amigo.'),
      const PromptEntry(letter: 'c', text: 'Seu amigo mortal descobre documentos familiares que o revelam por aquilo que você é. Como seu relacionamento muda? Você pode recuperar uma Memory esquecida relacionada ao ancestral do mortal.'),
    ],
    32: [
      const PromptEntry(letter: 'a', text: 'Você mantém um prisioneiro. Por que esta pessoa em particular? Por que não se alimenta dela? Crie um Personagem e uma Skill relacionada a mantê-los cativos.'),
      const PromptEntry(letter: 'b', text: 'Mortais resgatam seu prisioneiro. Crie dois resgatadores mortais. Perca um Resource.'),
      const PromptEntry(letter: 'c', text: 'Seu prisioneiro retorna a você, mas em seus próprios termos. Que é este estranho novo relacionamento?'),
    ],
    33: [
      const PromptEntry(letter: 'a', text: 'Você sabe onde as coisas antigas estão. Crie um Resource e transforme um Personagem inimigo em amigo.'),
      const PromptEntry(letter: 'b', text: 'Você publica um livro ou de alguma outra forma cimenta uma Memory (atual ou do seu Diário) de forma que nunca possa ser perdida. Desenhe uma estrela ao lado da Memory para indicar isso e mude a Memory para torná-la ligeiramente menos interessante. Esta Memory nunca mais pode ser alterada ou riscada. Ela não ocupa mais um slot de Memory.'),
      const PromptEntry(letter: 'c', text: 'Uma mudança massiva de poder acontece no reino mortal. Governos caem, guerras são travadas, e uma nova ordem é criada. Quem se beneficia? Check uma Skill. Cometa atos atrozes para ganhar um Resource relacionado a controlar pessoas inocentes. Adquira a Skill Join the Winning Side ou em vez disso check duas Skills.'),
    ],
    34: [
      const PromptEntry(letter: 'a', text: 'Você destrói algo importante para você em uma raiva sem propósito. Perca uma Memory preciosa ou destrua um Resource.'),
      const PromptEntry(letter: 'b', text: 'Seus frenesis aterrorizam até você mesmo. Você aprende a controlá-los ou em vez disso escolhe abraçar este horror? Mate um Personagem mortal, se houver um, ou crie uma Mark se não houver.'),
      const PromptEntry(letter: 'c', text: 'Arranque a própria pele do rosto na tentativa de expurgar-se da humanidade remanescente. Crie uma Mark. Como você cobre sua desfiguração daqui em diante?'),
    ],
    35: [
      const PromptEntry(letter: 'a', text: 'Você encontra o descendente de um antigo inimigo e o ajuda de alguma forma. Por que fez isso? Check uma Skill. Crie um Personagem mortal.'),
      const PromptEntry(letter: 'b', text: 'Eles retribuem sua bondade atacando aqueles que percebem como seus inimigos. Um Personagem é morto.'),
      const PromptEntry(letter: 'c', text: 'O mortal está em grave perigo. Check uma Skill ou perca um Resource para salvá-lo, caso contrário, eles morrem uma morte terrível.'),
    ],
    36: [
      const PromptEntry(letter: 'a', text: 'Os enganos que você pratica enganam até a si mesmo. Combine quaisquer três Traços para fabricar uma Experience que você acredita ser verdadeira.'),
      const PromptEntry(letter: 'b', text: "Puna alguém por causa desta Memory falsa. Você mata ou mutila um Personagem. Check uma Skill. Adquira a Skill I Know What's Real."),
      const PromptEntry(letter: 'c', text: 'Uma de suas Memories reais revela-se completamente fabricada, um devaneio febril tecido de teias de aranha. Apague completamente uma Memory.'),
    ],
    37: [
      const PromptEntry(letter: 'a', text: 'As coisas se tornam pó. Perca um Resource para o qual você não tem Memory correspondente. Não crie uma nova Experience para este Prompt, simplesmente acontece enquanto você encara em silêncio.'),
      const PromptEntry(letter: 'b', text: 'Você é uma criatura com hábitos de origem desconhecida. Perca uma Skill unchecked para a qual você não tem Memory correspondente.'),
      const PromptEntry(letter: 'c', text: 'Seus pensamentos estão calcificando, seus hábitos são tiranos. Você é quase capturado por um inimigo que tem estudado seus padrões por muitos anos. Quebre um Resource e recrie-o como algo novo e surpreendente.'),
    ],
    38: [
      const PromptEntry(letter: 'a', text: 'Seu ser inteiro se concentra em seus sentidos e sua fome. Crie uma Skill que demonstre sua natureza vampírica feral e perca uma Memory existente.'),
      const PromptEntry(letter: 'b', text: 'Você se move diferente dos humanos e eles sentem isso inconscientemente. Crie uma Mark.'),
      const PromptEntry(letter: 'c', text: 'Você sempre encontra os fracos, os vulneráveis. Adquira a Skill Cull the Herd. Não encontre os olhos dos fortes. Eles não são para você.'),
    ],
    39: [
      const PromptEntry(letter: 'a', text: 'A idade danificou seu Diário. Risque três substantivos das Memories em seu Diário, começando da entrada mais antiga. Se não tiver Diário, faça isso nos três primeiros substantivos de uma Memory de idade média.'),
      const PromptEntry(letter: 'b', text: 'Você faz uma nova cópia de seu Diário em ruínas. Em sua Memory de Diário mais recente, troque dois verbos um pelo outro. Se não tiver Diário, risque três verbos em suas Memories mais recentes.'),
      const PromptEntry(letter: 'c', text: 'Encontre uma ficha de personagem de uma jogada anterior deste jogo. Troque uma Memory por uma daquela ficha de personagem.'),
    ],
    40: [
      const PromptEntry(letter: 'a', text: 'Como você se esconde enquanto dorme? Que passos tomou para proteção? Check uma Skill e crie um Resource. Crie um Personagem servo mortal, se desejar.'),
      const PromptEntry(letter: 'b', text: 'Você é abordado por um Personagem sobrenatural desconhecido. Eles o levam em uma jornada bizarra, então oferecem consolo espiritual em troca de um juramento terrível. O que eles exigem? Você aceita? Se aceitar, ganhe uma Skill.'),
      const PromptEntry(letter: 'c', text: 'Os seres potentes que povoam os espaços além da visão foram revelados a você e nada será igual. Deixe este mundo bizarro influenciar fortemente o resto de seu jogo. Adquira a Skill I See In-Between.'),
    ],
    41: [
      const PromptEntry(letter: 'a', text: 'Seu corpo está distante das preocupações humanas. Perca um slot de Memory. Apague seu nome mais antigo existente.'),
      const PromptEntry(letter: 'b', text: 'Uma convenção social ou tabu de alguma parte há muito esquecida de sua existência está enraizada em seu ser. O que é? Como isso impede seu movimento na sociedade? Crie uma Mark.'),
      const PromptEntry(letter: 'c', text: 'Um fantasma o assombra, embora você não saiba se é real ou uma manifestação da loucura. Traga de volta um Personagem morto há muito como espírito.'),
    ],
    42: [
      const PromptEntry(letter: 'a', text: 'Que peça de tecnologia contemporânea você não consegue interagir devido à sua natureza vampírica? Como seu primeiro encontro com esta tecnologia quase o destruiu? Check uma Skill.'),
      const PromptEntry(letter: 'b', text: 'Você faz a conhecimento de um grupo de mortais que compartilham interesse em algum Resource que você possui. É um clube? São amigos? Crie três Personagens mortais. Desenvolva uma Skill relacionada ao Resource em questão.'),
      const PromptEntry(letter: 'c', text: 'Décadas passam. Você permanece sem idade enquanto seus amigos lentamente se encurvam e ressecam; você deve partir ou ser exposto como um monstro. Fique do lado de fora na escuridão, observando-os rirem enquanto contam histórias de como sentem sua falta.'),
    ],
    43: [
      const PromptEntry(letter: 'a', text: 'Você tem modos arcaicos apesar de seu foco em se misturar. Crie um Resource baseado em uma Skill checkada que reflita isso.'),
      const PromptEntry(letter: 'b', text: 'Troque os substantivos próprios entre duas Memories. Não crie uma Experience sobre isso.'),
      const PromptEntry(letter: 'c', text: 'Examinar um Resource que você possui desperta uma Memory esquecida. Esse Resource pertencia a outro Personagem, mas você havia esquecido isso. Ganhe tremenda perspicácia sobre sua história ao recordar esta Memory. Escreva esta Experience "esquecida" em sua Memory ou diretamente em um Diário. Para ser claro, você está criando uma nova Experience "esquecida", não trazendo de volta uma Memory que riscou.'),
    ],
    44: [
      const PromptEntry(letter: 'a', text: 'Um Personagem imortal que você conheceu retorna para cobrar uma dívida. O que é? Como eles mudaram? Você paga de boa vontade? Se tiver uma Memory deste Personagem, perca dois Resources; se não, perca três Resources e check uma Skill.'),
      const PromptEntry(letter: 'b', text: 'O que eles fizeram para enviá-lo à mais profunda desesperança? Apague sua Memory mais antiga. Você nunca a recuperará. Ganhe uma Skill.'),
      const PromptEntry(letter: 'c', text: 'Você desenvolve um plano e o executa com eficiência implacável, trazendo morte e destruição a um Personagem imortal. Você pode recuperar um Resource que eles tiraram, ou destruí-los. Check uma Skill.'),
    ],
    45: [
      const PromptEntry(letter: 'a', text: 'Seu corpo está sofrendo mais corrupção e mudança. Quando você nota estas novas mudanças? Crie uma Mark.'),
      const PromptEntry(letter: 'b', text: 'Seu corpo está se tornando mais eficaz à medida que se torna menos humano. Crie uma Skill baseada em uma de suas Marks.'),
      const PromptEntry(letter: 'c', text: 'Você encontra companheirismo em um grupo de mortais que estão de alguma forma fora da sociedade. Eles sabem o que você é? Eles se importariam? Crie dois Personagens mortais amigáveis, cada um relacionado a uma de suas Marks.'),
    ],
    46: [
      const PromptEntry(letter: 'a', text: 'Você é exposto e foge para uma terra distante. Converta quaisquer Resources estacionários em um novo Resource representando dinheiro ou tesouro portátil. Que nome você usa para viajar? Que profissão você reivindica quando descansa?'),
      const PromptEntry(letter: 'b', text: 'Você foge novamente, desta vez para um enclave ou colônia distante. Como você usa o domínio colonial em seu benefício? Escolha uma Skill: Occupier, Insurgent, Inconspicuous, ou Gone Native junto com um novo nome apropriado.'),
      const PromptEntry(letter: 'c', text: 'Revolução! Como um estrangeiro suspeito, você é aprisionado. Escape checkando duas Skills ou suborne sua liberdade com dois Resources. Gaste um Resource adicional para resgatar quaisquer companheiros de viagem.'),
    ],
    47: [
      const PromptEntry(letter: 'a', text: 'O mundo evoluiu de formas que você não consegue compreender, fazendo-o perder uma boa quantia de riqueza. O que aconteceu? Check uma Skill. Crie uma Skill que esperançosamente previna que isso aconteça novamente. Perca um Resource.'),
      const PromptEntry(letter: 'b', text: 'Você tem pessoas indefesas postas sob sua custódia. Crie uma Skill que o ajude a explorá-las. Derive-a de uma Memory feliz.'),
      const PromptEntry(letter: 'c', text: 'Você é impressionado pelo espírito de luta de uma de suas vítimas. O que eles fizeram? Como eles o lembram de suas próprias memories mais antigas? Eles sobreviveram? Crie um Personagem mortal.'),
    ],
    48: [
      const PromptEntry(letter: 'a', text: 'Você desperta coberto de poeira. Gerações se passaram. Seu lugar de sono foi selado. Como você escapa? Perca um Resource. Risque todos os Personagens mortais.'),
      const PromptEntry(letter: 'b', text: 'Um Mortal que você pensava estar morto ainda está vivo, de alguma forma. Notável! Traga de volta o Personagem mortal mais recentemente riscado.'),
      const PromptEntry(letter: 'c', text: 'Em seu longo sonhar, você descobre um caminho para terras além do real, um lugar fantástico de enormes terrores e grande beleza. Você pode abandonar esta Terra e ir onde ninguém possa segui-lo; deixe para trás todos os Personagens, Marks e Resources exceto uma Silver Sword e retorne ao Prompt 10. Prossiga daí, um vampiro sem Marks em um reino de sonhos. Se cair neste Prompt uma segunda vez, você desperta e nunca mais pode retornar. Se não viajar para esta terra dos sonhos, em vez disso adquira o Resource A Handwritten Book of Fantastic Dreams.'),
    ],
    49: [
      const PromptEntry(letter: 'a', text: 'Que Skill simples e prática prova ser inestimável em sua estranha existência? Como você a aprendeu? Crie uma Skill.'),
      const PromptEntry(letter: 'b', text: 'Como você veio a estar em um lugar de trabalhadores comuns? Qual Skill previamente checkada os convenceu a aceitá-lo? Como foi aquela noite de camaradagem? Crie um Personagem mortal. Check uma Skill.'),
      const PromptEntry(letter: 'c', text: 'Seus novos amigos se tornam uma fonte de alimento. Crie um Resource que reflita isso.'),
    ],
    50: [
      const PromptEntry(letter: 'a', text: 'Você é capturado em uma armadilha feita para predadores mortais. Que tipo de criminoso eles o tomam? Como esta experiência o ajuda a aprender a predar melhor os mortais? Crie uma nova Skill que azede a pureza de uma Memory agradável.'),
      const PromptEntry(letter: 'b', text: 'Você é quase descoberto e deve mudar drasticamente seus padrões de caça. Torne-se um membro das classes mais baixas e perca um Resource. Se já for das classes mais baixas, em vez disso torne-se um membro das mais altas e check uma Skill.'),
      const PromptEntry(letter: 'c', text: 'Você se junta a predadores mortais. Crie um Personagem mortal repugnante que se torna seu associado. Até você teme estas pessoas. Por quê?'),
    ],
    51: [
      const PromptEntry(letter: 'a', text: 'Quando você fomeja demais, torna-se uma criatura de caça desprovida de intelecto. Perca uma Experience aleatória de uma Memory em algum lugar no meio de sua lista de Memories.'),
      const PromptEntry(letter: 'b', text: 'Você encontra companheirismo em algo que não é humano. É um animal, ou talvez algo inanimado? Como você interage com ele? Como o encontrou, ou ele o encontrou? Crie um Personagem ou Resource para representar este companheiro.'),
      const PromptEntry(letter: 'c', text: 'Todas as coisas acabam, mas aparentemente não esta. Um Personagem mortal por quem você tem grande afeto não envelhece. É magia? Alguma forma de infecção? Eles ainda contam como um Personagem mortal, mas nunca morrerão de velhice.'),
    ],
    52: [
      const PromptEntry(letter: 'a', text: 'A beleza da aurora o chama. Crie um slot de Memory adicional dedicado à beleza, natureza ou paz.'),
      const PromptEntry(letter: 'b', text: 'Você fica tempo suficiente para ouvir o final do canto de um pássaro da manhã. Você é queimado pelo Sol. Crie uma Mark.'),
      const PromptEntry(letter: 'c', text: 'Estenda seus braços, sinta o calor. A luz atravessa suas pálpebras e você não é consumido em chamas. A luz solar (ou alguma outra condição ambiental) não o fere mais. Crie uma Skill sobre liberdade.'),
    ],
    53: [
      const PromptEntry(letter: 'a', text: 'Um Personagem mortal em quem você confiava, ou um de seus descendentes, lidera uma partida de caça. Que segredos compartilhados estão sendo usados contra você? Check uma Skill.'),
      const PromptEntry(letter: 'b', text: 'Você tem o Personagem problemático em sua mercê. Registre uma Experience de perdão.'),
      const PromptEntry(letter: 'c', text: 'Eles o traiem novamente e escapam. Perca um Resource ou ganhe uma Mark desfigurante.'),
    ],
    54: [
      const PromptEntry(letter: 'a', text: 'Seu sotaque estranho e modos antigos sempre o revelam como um estrangeiro, zombado e enganado na melhor das hipóteses ou odiado na pior. Sufoque estes traços inúteis convertendo uma Memory antiga em uma nova Skill para se misturar.'),
      const PromptEntry(letter: 'b', text: 'Suas memories antigas estão mudando para refletir as atitudes que você precisa no presente. Mude uma Memory para incorporar aspectos contemporâneos anacrônicos. Não crie uma nova Experience.'),
      const PromptEntry(letter: 'c', text: 'Descarte um Resource com mais de cem anos de idade.'),
    ],
    55: [
      const PromptEntry(letter: 'a', text: 'A introspecção atemporal se manifesta em atos criativos. Escolha uma Skill criativa baseada em uma Memory perdida.'),
      const PromptEntry(letter: 'b', text: 'Você se dedica a uma arte. Perca um Resource mas recupere uma Memory perdida.'),
      const PromptEntry(letter: 'c', text: 'Você alcança fama por sua arte mas deve permanecer nas sombras. Destrua um Resource em frustração. Ganhe uma Skill.'),
    ],
    56: [
      const PromptEntry(letter: 'a', text: 'Você começa uma construção fantástica que confunde os mortais ao seu redor. Dê apenas uma pista quanto ao seu propósito. Perca um Resource e ganhe a Skill Visionary.'),
      const PromptEntry(letter: 'b', text: 'Mortais tentam impedir você de realizar sua visão. Check uma Skill para perseverar. Que crime terrível você cometeu para proteger sua construção?'),
      const PromptEntry(letter: 'c', text: 'Você terminou sua construção. Por que você fez isso? Ela tem uma função? Ela muda o mundo?'),
    ],
    57: [
      const PromptEntry(letter: 'a', text: 'Seu conhecimento de coisas antigas se torna uma força. Baseado em uma Skill checkada, que conhecimento você compartilha com mortais contemporâneos? Check uma Skill. Crie um Resource.'),
      const PromptEntry(letter: 'b', text: 'Que humanos o procuram por seu conhecimento? O que você lhes dá? O que você toma? Crie um Personagem mortal que é mais inteligente e capaz do que você. Ganhe um Resource.'),
      const PromptEntry(letter: 'c', text: 'Você é levado ao local de um de seus crimes mais antigos. Quem o trouxe aqui? Por quê? Você se lembra? Check uma Skill. Se não tiver Memory deste crime, você será lembrado.'),
    ],
    58: [
      const PromptEntry(letter: 'a', text: 'A sociedade mudou. Como a viagem se tornou mais fácil para você? Recupere quaisquer Resources estacionários para os quais você ainda tenha uma Memory; eles são re-adicionados à sua lista de Resources.'),
      const PromptEntry(letter: 'b', text: 'Que memories são desenterradas ao vaguear por estes lugares antigos? Recupere uma Memory perdida relacionada ao Resource estacionário, ou ganhe um novo Resource tesouro que você havia escondido aqui.'),
      const PromptEntry(letter: 'c', text: 'Que armadilha grotesca foi preparada para você aqui? Perca um Resource, ganhe uma Mark.'),
    ],
    59: [
      const PromptEntry(letter: 'a', text: 'Um mortal descobre os diários de um Personagem morto há muito tempo, ou seu próprio Diário perdido, e o aborda. O que eles buscam? Ganhe uma Skill ou um Resource. Crie um Personagem mortal.'),
      const PromptEntry(letter: 'b', text: 'O mortal fere, envergonha ou expõe você. Check uma Skill enquanto os persegue infrutiferamente. Perca um Resource.'),
      const PromptEntry(letter: 'c', text: 'A luxúria do mortal por conhecimento proibido resulta no lançamento de um horror sobrenatural sobre o mundo. É uma monstruosidade gigantesca que eventualmente destruirá o mundo ou um horror pessoal determinado a destruí-lo em particular? Crie um Personagem imortal ou Personagens.'),
    ],
    60: [
      const PromptEntry(letter: 'a', text: 'Check uma Skill para evitar prisão como criminoso. O que aconteceu? Quem foi preso em seu lugar? Crie um Personagem mortal se necessário.'),
      const PromptEntry(letter: 'b', text: "Crie um Personagem mortal inocente. Eles foram executados por um crime que você cometeu. Com que hobby você estava brincando na noite em que foram postos à morte? Adquira a Skill It's None of my Concern."),
      const PromptEntry(letter: 'c', text: 'Uma classe inteira de pessoas é culpada por crimes que você cometeu. Adquira a Skill Always Have a Scapegoat. Quem sofre em seu lugar? Crie um Personagem amigo que representa estas pessoas e é ignorante de sua cumplicidade. Crie outro Personagem em posição de autoridade; eles sabem que estas pessoas são inocentes mas não se importam.'),
    ],
    61: [
      const PromptEntry(letter: 'a', text: 'Alguém o lembra de um Personagem amado morto há muito. Check uma Skill para cultivar o conhecimento deles. Crie um Personagem mortal.'),
      const PromptEntry(letter: 'b', text: 'Você frequentemente confunde mortais vivos com um Personagem morto. Adquira a Mark I See [Personagem Morto] Everywhere.'),
      const PromptEntry(letter: 'c', text: 'Seu corpo é antigo. Uma Mark se torna incapacitante. Você deve buscar assistência mortal. Crie um Personagem mortal especialmente capaz de ajudá-lo.'),
    ],
    62: [
      const PromptEntry(letter: 'a', text: 'Você percebe que algum tabu ou limitação antiga em que acreditava há muito tempo não se aplica mais. Que circunstâncias provocaram esta descoberta? Como isso torna sua existência mais satisfatória? Mude uma Skill checkada ou unchecked de forma relevante.'),
      const PromptEntry(letter: 'b', text: 'Você descobre um ponto de fraqueza onde uma vez foi forte. O que as eras tiraram de você? O que causa esta condição? Perca uma Skill checkada.'),
      const PromptEntry(letter: 'c', text: 'Você recebe uma lesão que o incapacita. Deixado sozinho você se recuperaria, mas pessoas prestativas o levam apressadamente para um hospital. Lá você desperta e percebe que é conhecido. Crie um Personagem: um profissional médico mortal horrorizado que sabe exatamente o que você é.'),
    ],
    63: [
      const PromptEntry(letter: 'a', text: 'Como você provê suas necessidades materiais banais? Registre uma Experience sobre o tempo em que isso deu errado. Check uma Skill.'),
      const PromptEntry(letter: 'b', text: 'Como você evita o olhar do governo? Crie uma Skill baseada em uma Memory.'),
      const PromptEntry(letter: 'c', text: 'Como você tenta enganar a si mesmo pensando que provê um serviço valioso à sociedade? Adquira a Skill Parasite.'),
    ],
    64: [
      const PromptEntry(letter: 'a', text: 'Vastos números de humanos estão migrando pelo mundo. Que grupo se torna fácil de se alimentar? Como você capitaliza sua indefesão? Crie um Resource.'),
      const PromptEntry(letter: 'b', text: 'Você manipula os líderes da sociedade para tornar um grupo de humanos ainda mais vulnerável à sua alimentação vampírica. Que sistema você constrói ao redor da vitimização destas pessoas? Check uma Skill, crie uma Skill relevante de uma Memory. Crie um Personagem central àqueles resistindo às suas maquinações.'),
      const PromptEntry(letter: 'c', text: 'A sociedade colapsa em escala global e não se recuperará por séculos. Milhões morrem de fome, governos se dissolvem, há assassinato nas ruas enquanto cidades queimam. Como você tira vantagem do caos? Check uma Skill. Crie dois novos Resources. Crie uma Skill. Que Personagem ascende a uma posição de liderança global nestes tempos horríveis?'),
    ],
    65: [
      const PromptEntry(letter: 'a', text: 'Uma posse revela ter valor financeiro como antiguidade. Troque seu Resource mais antigo por dois Resources contemporâneos.'),
      const PromptEntry(letter: 'b', text: 'Você experimenta intenso arrependimento por um Resource que deu ou perdeu. Faça qualquer coisa para recuperá-lo. Perca dois Resources ou check duas Skills e recupere um Resource perdido.'),
      const PromptEntry(letter: 'c', text: 'Objetos são transitórios. Tudo é nada. Jogue fora seu Resource mais antigo ou mais precioso.'),
    ],
    66: [
      const PromptEntry(letter: 'a', text: 'Seu conhecimento está ultrapassado. Perca uma Skill unchecked que agora é inútil.'),
      const PromptEntry(letter: 'b', text: 'Seu conceito de valor está desatualizado. Perca um Resource.'),
      const PromptEntry(letter: 'c', text: 'Você é tão antigo que não se parece mais com as pessoas de hoje. Crie uma Mark que reflita isso. Como você vem a perceber que seu próprio corpo não se encaixa mais?'),
    ],
    67: [
      const PromptEntry(letter: 'a', text: 'A linguagem em si o deixa para trás. Pessoas discutem conceitos que você não consegue compreender usando ferramentas que você não entende. Como este problema se manifesta dramaticamente? Crie um Personagem que o ensinará uma Skill para ajudar a compensar esta desvantagem.'),
      const PromptEntry(letter: 'b', text: 'Novas formas de comunicação oferecem novas formas de caçar. Modifique uma Memory antiga para incluir um uso anacrônico deste tipo de tecnologia de comunicação contemporânea. Check uma Skill, crie uma Skill.'),
      const PromptEntry(letter: 'c', text: 'A linguagem cresceu em algo fora de seu alcance. Você pode invocar padrões fonêmicos aos quais os mortais reagirão de certas formas, mas não pode mais compartilhar pensamentos ou sentimentos ou ideias abstratas. Crie uma Skill que expresse isso.'),
    ],
    68: [
      const PromptEntry(letter: 'a', text: 'Uma antiguidade apareceu que está diretamente ligada à sua vida mortal. Check uma Skill ou perca um Resource e ganhe a antiguidade como um Resource, então recupere uma de suas Memories mais antigas. Registre uma Experience sobre adquirir a antiguidade.'),
      const PromptEntry(letter: 'b', text: 'Por causa desta antiguidade, alguém começou a caçá-lo. Crie um Personagem mortal. Como eles quase o expõem? Check uma Skill ou perca um Resource.'),
      const PromptEntry(letter: 'c', text: 'O caçador mortal o encurrala. Você se torna a personificação de uma de suas Skills Checkadas para derrotá-los. Adquira uma Mark.'),
    ],
    69: [
      const PromptEntry(letter: 'a', text: 'Você cria uma ligação com um antigo Personagem inimigo sobre seu passado compartilhado, encontrando nele algo mais compreensível do que este mundo moderno. Check uma Skill. Vocês se tornam amigos. Compartilhe um Resource e ganhe um Resource que é compartilhado com você.'),
      const PromptEntry(letter: 'b', text: 'Você e seu amigo se aposentam para um lugar escondido. Lá vocês compartilham prazer real pela primeira vez em séculos. Crie uma Skill sobre amor e segurança.'),
      const PromptEntry(letter: 'c', text: 'Você e seu amigo tramam um plano fantástico e o levam a cabo. Check uma Skill. O que é? Vocês conquistam o mundo? Tragam os mortos de volta? Você pode encerrar o jogo agora, se apropriado.'),
    ],
    70: [
      const PromptEntry(letter: 'a', text: 'Mortais são cruéis e trabalham de formas fora de sua compreensão. Como você foi zombado ou vitimizado? Por que sua resposta foi ineficaz e custosa? Check uma Skill.'),
      const PromptEntry(letter: 'b', text: 'Uma Memory importante é manchada por sua exposição aos truques psicológicos da sociedade contemporânea. Modifique uma Memory para torná-la menos especial. Perca uma Skill anti-social unchecked.'),
      const PromptEntry(letter: 'c', text: 'Perca uma Memory. Registre uma Experience movida por desejo de itens de prestígio contemporâneo. Perca dois Resources, ganhe um Resource prestigioso.'),
    ],
    71: [
      const PromptEntry(letter: 'a', text: 'Um Personagem imortal foi destruído por mortais. Como você veio a saber disso? O que perdeu? Crie uma Skill baseada em uma Memory. Crie um Personagem imortal se necessário.'),
      const PromptEntry(letter: 'b', text: 'Como você foi involuntariamente responsável por esta morte? Que benefício menor ganhou? Ganhe um Resource.'),
      const PromptEntry(letter: 'c', text: 'Crie uma Experience falsa sobre um Personagem imortal, que o ajuda a fazer as pazes com suas memories deles.'),
    ],
    // PROMPTS DE FIM DE JOGO (72-80)
    72: [
      const PromptEntry(letter: 'a', text: 'Você é pego do lado de fora e destruído. O que aconteceu?', isEnding: true),
    ],
    73: [
      const PromptEntry(letter: 'a', text: 'Você alcança uma posição de estabilidade absoluta que pode sustentá-lo, inalterado, até que o Sol morra. O que isso significa?', isEnding: true),
    ],
    74: [
      const PromptEntry(letter: 'a', text: 'Você está fisicamente preso em um lugar do qual nunca será resgatado. No que você pensa pelos primeiros mil anos?', isEnding: true),
    ],
    75: [
      const PromptEntry(letter: 'a', text: 'Um velho amigo ou inimigo o assassina enquanto dorme. O que você vê naqueles segundos entre o sonho e a inexistência?', isEnding: true),
    ],
    76: [
      const PromptEntry(letter: 'a', text: 'Um governo o captura, sabendo o que você é. O que eles fazem com você?', isEnding: true),
    ],
    77: [
      const PromptEntry(letter: 'a', text: 'Seu corpo finalmente se desgasta. Você não consegue mais realizar seus padrões de alimentação. O que acontece?', isEnding: true),
    ],
    78: [
      const PromptEntry(letter: 'a', text: 'Criaturas como você tomaram a Terra. Qual é sua posição neste novo mundo?', isEnding: true),
    ],
    79: [
      const PromptEntry(letter: 'a', text: 'Você descobre uma forma de se tornar mortal. Você a toma? Como isso dará errado?', isEnding: true),
    ],
    80: [
      const PromptEntry(letter: 'a', text: 'Você se traduz para um plano superior. O que isso significa?', isEnding: true),
    ],
  };

  /// Retorna o próximo prompt válido baseado nas visitas anteriores.
  static PromptEntry? getNextEntry(int promptNumber, List<String> visitedLetters) {
    final entries = prompts[promptNumber];
    if (entries == null) return null;

    for (final entry in entries) {
      if (!visitedLetters.contains(entry.letter)) {
        return entry;
      }
    }
    return null;
  }

  /// Verifica se um prompt é de fim de jogo.
  static bool isEndingPrompt(int promptNumber) {
    final entries = prompts[promptNumber];
    if (entries == null || entries.isEmpty) return false;
    return entries.first.isEnding;
  }
}
