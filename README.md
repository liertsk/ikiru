# Ikiru

Projeto acadêmico de desenvolvimento de um jogo com perspectiva top-down, desenvolvido em Godot para a disciplina de **Fundamentos de Sistemas de Informação**. Utiliza *Eu Sou a Lenda*, de Richard Matheson, como referência literária.

Atualmente, o projeto consiste em um **protótipo técnico** que demonstra a implementação inicial de movimentação e gerenciamento espacial por grids. A proposta original do jogo orienta o desenvolvimento, mas nem todas as mecânicas planejadas foram implementadas nesta versão.

## Conceito

*Ikiru* é concebido como um jogo de sobrevivência centrado na relação entre permanência, vontade e necessidade de sobreviver.

A proposta busca explorar a tensão entre preservar as condições necessárias para continuar vivo e os custos que essa própria preservação impõe ao personagem.

A experiência originalmente planejada é organizada em ciclos nos quais o jogador administra suas ações, explora ambientes, obtém recursos, enfrenta ameaças e retorna à própria casa. A sobrevivência não depende apenas da capacidade de enfrentar perigos, mas também das decisões sobre quando agir, quanto tempo permanecer em determinado lugar e quais riscos aceitar.

## Proposta original de experiência

O planejamento inicial combina três formas principais de interação:

- **Exploração local:** movimentação em espaços organizados em grids, com deslocamento por células e interação com elementos do ambiente.
- **Planejamento e deslocamento:** escolha de destinos e atividades por meio de um mapa geral e de opções contextuais.
- **Encontros e ameaças:** situações de perigo que podem exigir fuga, posicionamento ou combate.

O ciclo de jogo foi concebido em torno da disponibilidade de ações, do tempo de permanência e das consequências das decisões. A casa funcionaria como ponto de partida e retorno, permitindo administrar recursos, tratar ferimentos e preparar a próxima expedição.

Esses elementos representam a direção de design do projeto, não funcionalidades integralmente disponíveis no protótipo atual.

## Estado atual do projeto

O desenvolvimento concentrou-se inicialmente na construção de uma base técnica para representar entidades em espaços organizados por grids.

Até o momento, foram implementados:

- **Movimentação básica do jogador:** deslocamento em quatro direções, com controle de velocidade e restrição de entradas direcionais simultâneas.
- **Sistema de grid:** representação de posições por coordenadas inteiras e conversão entre posição global e células.
- **Gerenciador posicional:** estrutura central responsável por criar grids, consultar posições, controlar ocupação e movimentar entidades entre células.
- **Componente posicional:** componente reutilizável associado às entidades, responsável por acompanhar e sincronizar sua posição lógica com o gerenciador.
- **Controle de ocupação:** validação de células disponíveis, recusa de ocupações indevidas e proteção contra registros duplicados.
- **Testes funcionais:** verificações de registro, reutilização do componente, movimentação, ocupação e prevenção de registros duplicados.

O projeto também possui uma cena de demonstração e estruturas de teste utilizadas para verificar o comportamento dos sistemas implementados. Elas fazem parte do material técnico do protótipo e não representam uma fase completa do jogo.

## Arquitetura e organização

A implementação procura separar as responsabilidades entre entidades, componentes e sistemas compartilhados.

O gerenciador posicional centraliza o controle das posições e da ocupação dos grids. As entidades utilizam componentes posicionais para se comunicar com esse sistema, evitando concentrar toda a lógica espacial nos scripts individuais de cada entidade.

Essa separação estabelece uma base reutilizável para futuras entidades e ambientes, sem exigir que cada uma implemente seu próprio mecanismo de controle de ocupação.

### Estrutura do projeto

```text
projeto/
├── addons/       # Extensões e plugins
├── assets/       # Recursos visuais, sonoros e fontes
├── docs/         # Documentação do projeto
├── resources/    # Recursos e configurações reutilizáveis
├── scenes/       # Cenas do projeto e demonstrações
└── scripts/      # Scripts e lógica dos sistemas
```

### Sistemas posicionais

A estrutura espacial possui duas partes principais:

- **GerenciadorPosicional:** mantém os grids e os registros de ocupação das entidades.
- **ComponentePosicional:** acompanha a posição de uma entidade e solicita ao gerenciador a atualização de sua posição lógica.

O gerenciador foi concebido para trabalhar com grids identificados por nomes, permitindo que diferentes espaços sejam representados dentro da mesma estrutura.

A posição física de uma entidade e sua posição lógica no grid são acompanhadas separadamente. Essa distinção permite que o controle espacial não dependa exclusivamente da movimentação física do objeto.

## Testes e validação

Os sistemas posicionais foram submetidos a testes funcionais em uma cena de demonstração.

Resultados registrados:

| Teste | Resultado |
|---|---|
| Registro inicial das entidades | Aprovado |
| Componente em diferentes entidades | Aprovado |
| Movimentação para célula livre | Aprovado |
| Recusa de ocupação de célula ocupada | Aprovado |
| Proteção contra registro duplicado | Aprovado |

Os cinco testes foram concluídos com sucesso na execução registrada.

Esses resultados validam os comportamentos específicos testados, mas não representam uma validação completa de todos os cenários possíveis ou de todas as funcionalidades planejadas.

## Funcionalidades planejadas e não implementadas

O planejamento original do MVP previa a integração de diferentes camadas de jogabilidade. Entretanto, elas não foram concluídas nesta versão.

Entre os sistemas ainda previstos estão:

- Interações contextuais com elementos do ambiente.
- Navegação entre ambientes e mapa geral.
- Gerenciamento de tempo e disponibilidade de ações.
- Coleta e gerenciamento de recursos.
- Comportamento de detecção e perseguição de inimigos.
- Sistema de combate.
- Ferimentos e tratamentos.
- Preparação e defesa da casa.
- Persistência do estado do jogo entre ciclos.
- Implementação do ciclo completo de jogo.

A existência de uma base posicional não significa que navegação, exploração, combate ou comportamento de inimigos já estejam disponíveis. Esses sistemas dependem de implementações posteriores.

## Tecnologias

- **Engine:** Godot 4.7.2
- **Linguagem:** GDScript
- **Renderização:** Compatibility
- **Versionamento:** Git e GitHub
- **Exportação:** preset Web configurado; execução da versão exportada ainda não validada.

## Organização do desenvolvimento

O desenvolvimento é organizado por meio de GitHub Issues e GitHub Projects.

O versionamento utiliza duas branches principais:

- `main`: versão integrada do projeto.
- `dev`: branch de desenvolvimento e integração das implementações.

As alterações são registradas por commits associados às etapas de desenvolvimento.

## Como abrir o projeto

1. Instale o Godot 4.7.2 ou uma versão compatível.
2. Clone o repositório.
3. Abra o Godot e importe o projeto selecionando o arquivo `project.godot`.
4. Execute as cenas disponíveis pelo editor para explorar as demonstrações técnicas.

A cena de demonstração e os testes posicionais permitem observar e verificar os sistemas atualmente implementados.

## Referência

Matheson, Richard. *Eu Sou a Lenda*.

A obra constitui a referência literária para o desenvolvimento conceitual de *Ikiru*.