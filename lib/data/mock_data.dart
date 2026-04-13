import 'models/conteudo_model.dart';

final List<ConteudoModel> ementaMock = [
  ConteudoModel(
    titulo: "1. Introdução ao Dart",
    descricao: "O Dart é uma linguagem moderna, orientada a objetos e a base do Flutter. "
               "Sua sintaxe é clara e permite o desenvolvimento de apps performáticos.\n\n"
               "Pratique este código no DartPad: https://dartpad.dev",
    nivel: "Estagiário",
    perguntas: [
      Pergunta(questao: "O Dart é a base de qual framework?", opcoes: ["React", "Flutter", "Angular"], indexCorreta: 1),
      Pergunta(questao: "Onde posso testar Dart online?", opcoes: ["DartPad", "FacePad", "NotePad"], indexCorreta: 0),
      Pergunta(questao: "Dart é uma linguagem...", opcoes: ["Só funcional", "Orientada a Objetos", "De baixo nível"], indexCorreta: 1),
      Pergunta(questao: "O Dart foi criado por quem?", opcoes: ["Google", "Facebook", "Microsoft"], indexCorreta: 0),
      Pergunta(questao: "A sintaxe do Dart é similar a:", opcoes: ["C# e Java", "Python", "Assembly"], indexCorreta: 0),
    ],
  ),
  ConteudoModel(
    titulo: "2. Primeiro Widget",
    descricao: "No Flutter, tudo é um widget. A composição de widgets define toda a interface do seu aplicativo.\n\nCatálogo de Widgets: https://docs.flutter.dev/development/ui/widgets",
    nivel: "Estagiário",
    perguntas: [
      Pergunta(questao: "No Flutter, tudo é um...", opcoes: ["Arquivo", "Widget", "Plugin"], indexCorreta: 1),
      Pergunta(questao: "O Scaffold serve para...", opcoes: ["Estruturar a tela", "Somar números", "Mudar a cor"], indexCorreta: 0),
      Pergunta(questao: "Qual widget cria listas?", opcoes: ["Column", "ListView", "Row"], indexCorreta: 1),
      Pergunta(questao: "O Container é usado para...", opcoes: ["Layout e estilo", "Só texto", "Navegação"], indexCorreta: 0),
      Pergunta(questao: "Widgets são organizados em...", opcoes: ["Fila", "Árvore", "Pilha fixa"], indexCorreta: 1),
    ],
  ),
  ConteudoModel(
    titulo: "3. Widgets Stateful vs Stateless",
    descricao: "Stateless não muda o estado. Stateful é dinâmico e permite que a tela mude durante o uso.\n\n Entenda o Estado: https://docs.flutter.dev/development/ui/interactive",
    nivel: "Júnior",
    perguntas: [
      Pergunta(questao: "Widget que não altera dados:", opcoes: ["Stateful", "Stateless", "Dynamic"], indexCorreta: 1),
      Pergunta(questao: "Widget para telas dinâmicas:", opcoes: ["Stateless", "Stateful", "Const"], indexCorreta: 1),
      Pergunta(questao: "O que reconstrói a UI?", opcoes: ["setState", "print", "dispose"], indexCorreta: 0),
      Pergunta(questao: "Um botão que muda de cor é:", opcoes: ["Stateless", "Stateful", "Icon"], indexCorreta: 1),
      Pergunta(questao: "Onde fica o estado?", opcoes: ["No objeto State", "Na main", "No pubspec"], indexCorreta: 0),
    ],
  ),
  ConteudoModel(
    titulo: "4. Arquitetura em Camadas",
    descricao: "Separamos o app em UI, Logic e Data para facilitar a manutenção e seguir o SRP.\n\n Guia de Arquitetura: https://docs.flutter.dev/app-architecture",
    nivel: "Pleno",
    perguntas: [
      Pergunta(questao: "O que significa SRP?", opcoes: ["Responsabilidade Única", "Sistema Rápido", "Soma Real"], indexCorreta: 0),
      Pergunta(questao: "Camada da Interface:", opcoes: ["Data", "Logic", "UI"], indexCorreta: 2),
      Pergunta(questao: "Camada das Regras:", opcoes: ["Logic", "UI", "Data"], indexCorreta: 0),
      Pergunta(questao: "Camada dos Dados:", opcoes: ["UI", "Data", "Main"], indexCorreta: 1),
      Pergunta(questao: "Benefício da Arquitetura:", opcoes: ["Mais bugs", "Escalabilidade", "Código bagunçado"], indexCorreta: 1),
    ],
  ),
  ConteudoModel(
    titulo: "5. Navegação e Pilha",
    descricao: "A navegação no Flutter funciona como uma pilha (Stack). Usamos Push para entrar e Pop para sair.\n\nGuia de Navegação: https://docs.flutter.dev/development/ui/navigation",
    nivel: "Sênior",
    perguntas: [
      Pergunta(questao: "Comando para ir para nova tela:", opcoes: ["Navigator.push", "Navigator.pop", "Go"], indexCorreta: 0),
      Pergunta(questao: "Comando para voltar:", opcoes: ["Push", "Pop", "Back"], indexCorreta: 1),
      Pergunta(questao: "Navegação funciona como uma:", opcoes: ["Fila", "Pilha", "Lista"], indexCorreta: 1),
      Pergunta(questao: "O que é a 'bagagem'?", opcoes: ["Parâmetros", "Malas", "Imagens"], indexCorreta: 0),
      Pergunta(questao: "MaterialPageRoute é usado para:", opcoes: ["Estilo", "Transição de tela", "Dados"], indexCorreta: 1),
    ],
  ),
];