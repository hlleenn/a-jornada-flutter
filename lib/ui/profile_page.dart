import 'package:flutter/material.dart';
import '../logic/jornada_controller.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = JornadaController();
    return Scaffold(
      appBar: AppBar(title: const Text("Meu Perfil")),
      body: Column(
        children: [
          const SizedBox(height: 20),
          Text(controller.nomeUsuario, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          Text("Nível: ${controller.nivelAtual}"),
          Padding(
            padding: const EdgeInsets.all(20),
            child: LinearProgressIndicator(value: controller.calcularProgresso()),
          ),
          ...controller.missoes.map((m) => ListTile(title: Text(m), leading: const Icon(Icons.check))),
        ],
      ),
    );
  }
}