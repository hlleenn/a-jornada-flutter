A Jornada Flutter - Gamified Learning App
Este projeto é uma aplicação educacional gamificada desenvolvida como parte da disciplina de Desenvolvimento de Dispositivos Móveis no Centro Universitário Católica de Santa Catarina. O objetivo é ensinar conceitos fundamentais de Flutter e Dart através de uma jornada de progressão de carreira, onde o usuário evolui de Estagiário a Sênior.

O Projeto
O aplicativo simula um ambiente de aprendizado contínuo, utilizando mecânicas de jogos para engajar o estudante na ementa da disciplina.

Principais Funcionalidades:
Progressão por Trilhas: 5 módulos técnicos (Dart, Widgets, Stateful/Stateless, Arquitetura e Navegação).

Mecânica de Bloqueio: O acesso a níveis superiores é restrito até que o usuário atinja a pontuação mínima (3/5) no quiz atual.

Sistema de XP e Pontuação: Acúmulo de experiência baseado no desempenho individual em cada desafio.

Conteúdo Rico: Integração de material teórico com links externos para documentação oficial e ambiente de testes (DartPad).

Arquitetura e Engenharia
O software foi construído seguindo boas práticas de engenharia de software para garantir manutenibilidade e escalabilidade:

Padrão de Camadas: Separação clara entre UI (Widgets), Logic (Controllers) e Data (Models e Mocks).

Princípio de Responsabilidade Única (SRP): Classes focadas em funções específicas, facilitando a testabilidade.

Gerenciamento de Estado: Implementação de lógica reativa para atualização de progresso e desbloqueio de módulos em tempo real.

Clean Code: Código escrito com foco em legibilidade, utilizando tipagem forte e boas práticas de Dart.

Tecnologias Utilizadas
Flutter SDK (UI Framework)
Dart (Linguagem de Programação)
Material Design 3 (Design System)

Acadêmicos (Software Engineering Student)
Cintia Wilbert Lorenzetti
Hellen Cristina Oliveira 
Tasciane Negelski Broca
Tatiane Levandowski

Referências Técnicas
Flutter Documentation
DartPad

Como executar o projeto
Certifique-se de ter o Flutter instalado em sua máquina.

Clone o repositório:

Bash
git clone https://github.com/seu-usuario/a-jornada-flutter.git
Instale as dependências:

Bash
flutter pub get
Execute o app:

Bash
flutter run
Nota para recrutadores: Este projeto demonstra habilidades em navegação complexa, persistência de estado em memória, estruturação de dados e criação de interfaces responsivas seguindo os padrões modernos de UX.