
# Análise metodológica do desenvolvimento

## 1. Considerações iniciais

Respeitando formalmente a data de entrega, não pretendo realizar novas alterações diretamente no código contido neste repositório. Registro, por meio deste documento, meu fluxo de pensamento, desenvolvimento, preparação, implementação e as dificuldades encontradas ao longo do processo.

## 2. Concepção e definição da proposta

Meu intuito inicial era ambíguo. Sabia claramente o que não queria fazer: não queria desenvolver um *tower defense* ou uma versão reduzida de *Project Zomboid*. Por isso, dediquei a primeira semana do trabalho a pensar em como prototipar algo que ressoasse com a proposta temática sem necessariamente reproduzir os mesmos moldes tradicionalmente utilizados pelo gênero de sobrevivência.

Na segunda semana, cheguei à conclusão de que queria desenvolver um protótipo arquitetural centrado em poucos ambientes e em um sistema de combate por turnos com elementos de ação ativa.

Em termos referenciais, imaginava uma combinação entre a estrutura de exploração de um RPG Maker e elementos dos gêneros de puzzle, estratégia e RPG tático. Algumas das principais referências nesse processo foram *Crypt of the NecroDancer*, *Final Fantasy Tactics* e *Fire Emblem*.

Essas inspirações influenciaram diretamente minha decisão arquitetural de desenvolver sistemas de grids que comportassem tanto a possibilidade de combate por turnos quanto uma movimentação espacial mais livre. Quando associados às características do gênero de sobrevivência, esses sistemas conduziram ao esboço de outras estruturas, como gerenciamento de tempo, disponibilidade de ações, interações e defesa da casa.

## 3. Ambição arquitetural e perda de escopo

A proposta passou a depender de uma estrutura de gerenciamento espacial que pudesse atender a diferentes necessidades de representação e interação com o ambiente. Minha intenção era estabelecer uma base suficientemente reutilizável para comportar diferentes comportamentos e possibilidades de interação, em vez de desenvolver sistemas isolados para cada mecânica.

Entretanto, minha preocupação em construir uma arquitetura distinta, acompanhada da busca por uma identidade mecânica própria, somada às demais responsabilidades cotidianas e estudantis, contribuiu para a perda de controle sobre o escopo do projeto.

Ao final, consegui estabelecer um direcionamento arquitetural relativamente claro, mas alcancei um nível de implementação consideravelmente inferior ao que havia inicialmente planejado.

Não queria desenvolver apenas um personagem caminhando sobre um *TileMap*, coletando itens de um pacote de recursos do itch.io e participando de um sistema de combate genérico. A busca por uma identidade própria foi justamente o que tornou a proposta potencialmente distinta, mas também contribuiu para que ela permanecesse concretamente incompleta dentro do prazo estabelecido.

Essa diferença entre a ambição conceitual e a implementação alcançada constitui uma das principais questões deste desenvolvimento.

## 4. Conclusão

Considero que o principal resultado deste desenvolvimento não foi a concretização da experiência de jogo originalmente idealizada, mas a construção de uma compreensão mais clara sobre as estruturas técnicas necessárias para viabilizá-la.

O processo evidenciou uma dificuldade metodológica da qual pretendo tirar proveito em projetos futuros: a tendência de expandir a investigação arquitetural antes de estabelecer uma implementação mínima que valide a experiência pretendida. Embora a busca por modularidade, reutilização e distinção técnica tenha orientado decisões importantes, ela também consumiu tempo e atenção que deveriam ter sido distribuídos de maneira mais equilibrada entre planejamento, implementação e validação.

Reconheço, portanto, que a ambição inicial não foi adequadamente ajustada às condições e ao prazo disponíveis. A tentativa de desenvolver uma identidade mecânica própria acabou tornando o escopo excessivamente dependente de estruturas que ainda precisavam ser concebidas e implementadas.

Ainda assim, não considero o desenvolvimento improdutivo. A implementação do sistema posicional, de seu componente reutilizável e dos testes funcionais estabeleceu uma base concreta a partir da qual posso continuar investigando as possibilidades do projeto. Mais do que isso, o processo permitiu identificar limitações na minha própria organização de trabalho, especialmente na definição de prioridades e na necessidade de estabelecer entregáveis intermediários verificáveis.

Por fim, *Ikiru* permanece como uma proposta parcialmente concretizada. O protótipo apresentado representa um recorte técnico de uma intenção maior, não sua realização integral. A distância entre ambos não deve ser ocultada, mas reconhecida como parte dos resultados deste processo de desenvolvimento.
