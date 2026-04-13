class Pergunta {
  final String questao;
  final List<String> opcoes;
  final int indexCorreta;

  Pergunta({required this.questao, required this.opcoes, required this.indexCorreta});
}

class ConteudoModel {
  final String titulo;
  final String descricao;
  final String nivel;
  final List<Pergunta> perguntas; // As 5 perguntas por tema

  ConteudoModel({
    required this.titulo, 
    required this.descricao, 
    required this.nivel,
    required this.perguntas,
  });
}