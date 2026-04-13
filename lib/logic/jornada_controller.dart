class JornadaController {
  String nomeUsuario = "Leandro Costa"; 
  
  // XP Global: 250 XP agora completa os 100% da barra
  static int xpAcumulado = 0; 
  static int xpProximoNivel = 250; 

  static List<int> acertosPorModulo = [0, 0, 0, 0, 0];
  static List<int> modulosDesbloqueados = [0]; 

  static void processarConquista(int indiceModulo, int acertosObtidos) {
    // Cada acerto vale 10 XP (Total 250 XP em 5 módulos)
    xpAcumulado += (acertosObtidos * 10);

    if (acertosObtidos > acertosPorModulo[indiceModulo]) {
      acertosPorModulo[indiceModulo] = acertosObtidos;
    }

    if (acertosObtidos >= 3 && !modulosDesbloqueados.contains(indiceModulo + 1)) {
      modulosDesbloqueados.add(indiceModulo + 1);
    }
  }

  double calcularProgresso() {
    double progresso = xpAcumulado / xpProximoNivel;
    return progresso > 1.0 ? 1.0 : progresso; // Garante que não passe de 100%
  }
  
  String get nivelAtual {
    int maiorModulo = modulosDesbloqueados.reduce((a, b) => a > b ? a : b);
    
    switch (maiorModulo) {
      case 0: return "Estagiário";
      case 1: return "Estagiário";
      case 2: return "Júnior";
      case 3: return "Pleno";
      case 4: return "Sênior"; 
      default: return "Estagiário";
    }
  }

  List<String> missoes = [
    "Complete todos os modulos e se torne Senior no Treinamento Dev Flutter."
  ];
}