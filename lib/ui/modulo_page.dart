import 'package:flutter/material.dart';
import '../data/models/conteudo_model.dart';
import '../data/mock_data.dart'; // Importante para localizar o índice do módulo
import '../logic/jornada_controller.dart'; // Importante para a lógica do cadeado

class ModuloPage extends StatefulWidget {
  final ConteudoModel modulo;
  const ModuloPage({super.key, required this.modulo});

  @override
  State<ModuloPage> createState() => _ModuloPageState();
}

class _ModuloPageState extends State<ModuloPage> {
  int perguntaAtual = 0;
  bool mostrarQuiz = false;
  int acertos = 0;
  bool cursoFinalizado = false;

  void responder(int index) {
    if (index == widget.modulo.perguntas[perguntaAtual].indexCorreta) acertos++;
    setState(() {
      if (perguntaAtual < widget.modulo.perguntas.length - 1) {
        perguntaAtual++;
      } else {
        cursoFinalizado = true;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(widget.modulo.titulo, style: const TextStyle(color: Colors.black87)),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.blueAccent),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        child: cursoFinalizado 
            ? _buildResultado() 
            : (mostrarQuiz ? _buildQuiz() : _buildConteudoRico()),
      ),
    );
  }

  // --- O FRONT LINDO: Focado no Conteúdo Técnico ---
  Widget _buildConteudoRico() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: Colors.blueAccent.withOpacity(0.1),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text("Nível Necessário: ${widget.modulo.nivel}", 
              style: const TextStyle(color: Colors.blueAccent, fontWeight: FontWeight.bold, fontSize: 12)),
        ),
        const SizedBox(height: 24),
        const Text("Material de Estudo", 
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, letterSpacing: -0.5)),
        const SizedBox(height: 16),
        Text(
          widget.modulo.descricao,
          style: TextStyle(fontSize: 18, color: Colors.grey[800], height: 1.6, fontWeight: FontWeight.w400),
        ),
        const SizedBox(height: 40),
        const Divider(),
        const SizedBox(height: 20),
        Center(
          child: ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blueAccent,
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            icon: const Icon(Icons.play_lesson_outlined, color: Colors.white),
            label: const Text("INICIAR DESAFIOS", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            onPressed: () => setState(() => mostrarQuiz = true),
          ),
        ),
      ],
    );
  }

  // --- O QUIZ: Integrado ao estilo ---
  Widget _buildQuiz() {
    final pergunta = widget.modulo.perguntas[perguntaAtual];
    return Column(
      children: [
        LinearProgressIndicator(value: (perguntaAtual + 1) / 5, minHeight: 6, borderRadius: BorderRadius.circular(10)),
        const SizedBox(height: 30),
        Text("Questão ${perguntaAtual + 1} de 5", style: const TextStyle(color: Colors.blueAccent, fontWeight: FontWeight.bold)),
        const SizedBox(height: 20),
        Text(pergunta.questao, textAlign: TextAlign.center, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        const SizedBox(height: 40),
        ...List.generate(pergunta.opcoes.length, (index) => 
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: OutlinedButton(
              style: OutlinedButton.styleFrom(
                minimumSize: const Size(double.infinity, 60),
                side: BorderSide(color: Colors.grey[300]!),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              onPressed: () => responder(index),
              child: Text(pergunta.opcoes[index], style: const TextStyle(color: Colors.black87, fontSize: 16)),
            ),
          )
        ),
      ],
    );
  }

  // --- O CONFEITO COM LÓGICA DE DESBLOQUEIO E XP ---
  Widget _buildResultado() {
    bool passou = acertos >= 3;

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const SizedBox(height: 50),
        Icon(
          passou ? Icons.check_circle_outline : Icons.highlight_off, 
          size: 100, 
          color: passou ? Colors.green : Colors.red
        ),
        const SizedBox(height: 24),
        Text(passou ? "Módulo Concluído!" : "Tente Novamente", 
            style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        Text("Você acertou $acertos de 5 questões.", style: const TextStyle(fontSize: 18, color: Colors.grey)),
        const SizedBox(height: 40),
        Text(
          passou 
            ? "🎉 Parabéns! Você subiu de nível e liberou o próximo módulo!" 
            : "Ops! Você precisa de pelo menos 3 acertos para avançar.",
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 20, 
            color: passou ? Colors.blueAccent : Colors.redAccent, 
            fontWeight: FontWeight.bold
          )
        ),
        const SizedBox(height: 50),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.black87,
              padding: const EdgeInsets.symmetric(vertical: 18),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            onPressed: () {
              // Chama o novo método centralizado para registrar acertos, XP e desbloqueio
              JornadaController.processarConquista(
                ementaMock.indexOf(widget.modulo), 
                acertos
              );
              Navigator.pop(context);
            },
            child: const Text("VOLTAR À JORNADA", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          ),
        ),
      ],
    );
  }
}