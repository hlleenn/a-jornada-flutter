import 'package:flutter/material.dart';
import '../data/mock_data.dart';
import '../logic/jornada_controller.dart';
import 'modulo_page.dart';
import 'profile_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // Função do "confeito" final para quando o usuário termina TUDO
  void _mostrarConfeitoFinal(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("🎉 Jornada Concluída!"),
        content: const Text(
          "Parabéns, Hellen! Você finalizou todos os módulos e dominou a base do Flutter. "
          "Sua jornada de Estagiário está completa!",
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Show!"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Treinamento Dev Flutter"),
        backgroundColor: Colors.blueAccent,
        actions: [
          IconButton(
            icon: const Icon(Icons.account_circle, size: 30),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ProfilePage()),
              );
            },
          )
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(10),
        itemCount: ementaMock.length,
        itemBuilder: (context, index) {
          final item = ementaMock[index];

          // LÓGICA DO CADEADO: Verifica no Controller se este índice está liberado
          final bool estaBloqueado = !JornadaController.modulosDesbloqueados.contains(index);

          return Card(
            elevation: estaBloqueado ? 1 : 3,
            margin: const EdgeInsets.symmetric(vertical: 8),
            // Se estiver bloqueado, deixamos o Card meio transparente
            color: estaBloqueado ? Colors.grey[200] : Colors.white,
            child: ListTile(
              enabled: !estaBloqueado, // Desabilita interação se bloqueado
              leading: CircleAvatar(
                backgroundColor: estaBloqueado ? Colors.grey : Colors.blueAccent,
                child: Icon(
                  estaBloqueado ? Icons.lock : Icons.play_arrow,
                  color: Colors.white,
                  size: 20,
                ),
              ),
              title: Text(
                item.titulo,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: estaBloqueado ? Colors.grey : Colors.black87,
                ),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    estaBloqueado ? "Conclua o nível anterior para liberar" : "Nível: ${item.nivel}",
                    style: TextStyle(color: estaBloqueado ? Colors.grey : Colors.blueGrey),
                  ),
                  if (!estaBloqueado) 
                    Padding(
                      padding: const EdgeInsets.only(top: 4.0),
                      child: Text(
                        "⭐ Melhor Score: ${JornadaController.acertosPorModulo[index]} / 5",
                        style: const TextStyle(color: Colors.blueAccent, fontWeight: FontWeight.bold, fontSize: 12),
                      ),
                    ),
                ],
              ),
              trailing: Icon(
                Icons.arrow_forward_ios,
                size: 16,
                color: estaBloqueado ? Colors.grey : Colors.blueAccent,
              ),
              onTap: estaBloqueado
                  ? null // Se bloqueado, não faz nada
                  : () async {
                      // Usamos 'await' para esperar o usuário voltar da tela de módulo
                      await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ModuloPage(modulo: item),
                        ),
                      );
                      
                      // Quando ele volta, o setState reconstrói a lista e abre o próximo cadeado!
                      setState(() {});

                      // Se for o último módulo e ele acabou de fazer, mostra o parabéns
                      if (index == ementaMock.length - 1) {
                        _mostrarConfeitoFinal(context);
                      }
                    },
            ),
          );
        },
      ),
    );
  }
}