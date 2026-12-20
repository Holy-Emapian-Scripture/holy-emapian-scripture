#import "@preview/ctheorems:1.1.3": *

#import "@preview/lovelace:0.3.0": *

#show: thmrules.with(qed-symbol: $square$)



#import "@preview/codly:1.3.0": *

#import "@preview/codly-languages:0.1.1": *

#show: codly-init.with()

#codly(languages: codly-languages, stroke: 1pt + luma(100))



#import "@preview/tablex:0.0.9": tablex, rowspanx, colspanx, cellx



#set page(width: 21cm, height: 30cm, margin: 1.5cm)



#set par(

  justify: true

)



#set figure(supplement: "Figura")



#set heading(numbering: "1.1.1")



#let theorem = thmbox("theorem", "Teorema")

#let corollary = thmplain(

  "corollary",

  "Corolário",

  base: "theorem",

  titlefmt: strong

)

#let definition = thmbox("definition", "Definição", inset: (x: 1.2em, top: 1em))

#let example = thmplain("example", "Exemplo").with(numbering: none)

#let proof = thmproof("proof", "Demonstração")



#set math.equation(

  numbering: "(1)",

  supplement: none,

)

#show ref: it => {

  if it.element != none and it.element.func() == math.equation {

    link(it.target)[(#it)]

  } else {

    it

  }

}



#set text(

  font: "Atkinson Hyperlegible",

  size: 12pt,

)



#show heading: it => {

  if it.level == 1 {

    [

      #block(

        width: 100%,

        height: 1cm,

        text(

          size: 1.5em,

          weight: "bold",

          it.body

        )

      )

    ]

  } else {

    it

  }

}



// ============================ PRIMEIRA PÁGINA =============================

#align(center + top)[

  FGV EMAp



  Jaime Willian Carneiro da Silva

]



#align(horizon + center)[

  #text(17pt)[

    Inteligência Artificial

  ]



  #text(14pt)[

    Listas de Exercícios Resolvidas — A1

  ]

]



#align(bottom + center)[

  Rio de Janeiro



  2026

]



#pagebreak()



#block(

  width: 100%,

  fill: rgb(255, 148, 162),

  inset: 1em,

  stroke: 1.5pt + rgb(117, 6, 21),

  radius: 5pt

)[

  *Nota*: Este documento reúne os enunciados originais e as resoluções das listas de exercícios feitas por Jaime Willian Carneiro da Silva ao cursar a disciplina de *Inteligência Artificial* (A1 — Prof. Antonio Carlos Saraiva Branco, FGV EMAp), abrangendo Resolução de Problemas por Busca (Capítulo 3) e Lógica Proposicional e de Primeira Ordem (Capítulos 7, 8 e 9).

]



// ============================ PÁGINAS POSTERIORES =========================

#outline(title: "Conteúdo")



#pagebreak()



#align(center + horizon)[

  = Lista 1 — Resolução de Problemas por Busca (Capítulo 3)

]



#pagebreak()



_Livro: Inteligência Artificial — Russell/Norvig, Capítulo 3. Resoluções de 8 de abril de 2026._



== Questão 1 — Encontro de Dois Amigos na Romênia

*Enunciado*: Suponha que dois amigos vivam em cidades de locais diferentes em um mapa, tais como mostra o mapa da Romênia. Suponha que, de cada vez, podemos mover simultaneamente cada amigo para uma cidade vizinha no mapa. A quantidade de tempo necessário para se deslocar da cidade $i$ à vizinha $j$ é igual à distância da estrada $d(i, j)$ entre as cidades, mas a cada vez que o amigo que chega primeiro deve esperar até o outro chegar (e telefonar para o primeiro do celular) antes que comece a próxima vez de se movimentarem. Queremos que os dois amigos se encontrem o mais rápido possível.

- *a.* Escreva uma formulação detalhada para esse problema de busca (será útil definir alguma notação formal).

- *b.* Seja $D(i, j)$ a distância em linha reta entre as cidades $i$ e $j$. Qual das seguintes funções heurísticas é admissível? (i) $D(i, j)$, (ii) $2 dot D(i, j)$, (iii) $D(i, j) \/ 2$.

- *c.* Há mapas completamente conectados para os quais não existe solução?

- *d.* Há mapas em que todas as soluções requerem que um amigo visite a mesma cidade duas vezes?



// [IMAGEM 1] Mapa da Romênia (Lista 1, Questão 1 — opcional, citado no enunciado)

#figure(

  image("images/mapa-romenia.png", width: 65%),

  caption: [Mapa da Romênia utilizado na formulação do problema de encontro dos dois amigos.]

)



*Resolução*:



*a) Formulação do problema de busca*:

- *Estados*: pares ordenados $(i, j)$ representando as posições dos amigos 1 e 2.

- *Estado inicial*: $(A, B)$, onde $A$ e $B$ são as cidades de partida.

- *Ações*: mover os amigos 1 e 2 para cidades vizinhas, ou seja, de $(i, j)$ para $(k, l)$ tais que $k$ é vizinha de $i$ e $l$ é vizinha de $j$.

- *Modelo de transição*: mover do estado $(i, j)$ para $(k, l)$.

- *Teste de objetivo*: estado $(i, j)$ tal que $i = j$.

- *Custo de passo*: $c((i, j), (k, l)) = max(d(i, k), d(j, l))$.



*b) Admissibilidade das heurísticas com distância em linha reta $D(i, j)$*:

1. $D(i, j)$: *Inadmissível*. Se a distância em linha reta entre os amigos for $100 "km"$, eles podem se encontrar no ponto médio percorrendo $50 "km"$ cada; logo $D(i, j)$ superestima o custo real.

2. $2 dot D(i, j)$: *Inadmissível* (superestima ainda mais que $D(i, j)$).

3. $D(i, j) \/ 2$: *Admissível* (nunca superestima o tempo mínimo de encontro).



*c)* *Sim*, por exemplo *grafos bipartidos* (ou mapas lineares/caminhos onde os amigos começam a uma distância ímpar). Como ambos se movem simultaneamente, a cada passo trocam de partição e nunca se encontram no mesmo vértice.



*d)* *Sim*. Por exemplo, quando um amigo chega rapidamente ao ponto de encontro enquanto o outro ainda percorre uma estrada longa; o primeiro amigo pode precisar ir a uma cidade vizinha e voltar enquanto aguarda o segundo.



== Questão 2 — Missionários e Canibais

*Enunciado*: O problema de missionários e canibais é normalmente enunciado como a seguir. Três missionários e três canibais estão em um lado de um rio, juntamente com um barco que pode levar uma ou duas pessoas. Descubra um meio de fazer todos atravessarem o rio sem deixar que um grupo de missionários de um lado fique em número menor que o número de canibais nesse mesmo lado do rio. Esse problema é famoso em IA porque foi assunto do primeiro artigo que abordou a formulação de problemas a partir de um ponto de vista analítico (Amarel, 1968).



Formule o problema precisamente, fazendo apenas as especificações necessárias para assegurar uma solução válida. Faça um diagrama do espaço de estados completo.



*Resolução*:

- *Estado*: tripla $(M, C, B)$, onde $M$ é o número de missionários na margem esquerda, $C$ é o número de canibais na margem esquerda e $B in {0, 1}$ indica a posição do barco ($1$ na esquerda, $0$ na direita). Na margem direita há $3 - M$ missionários e $3 - C$ canibais.

- *Condição de segurança*: se $M > 0 ==> M >= C$, e se $3 - M > 0 ==> 3 - M >= 3 - C$.

- *Estado inicial*: $(3, 3, 1)$.

- *Teste de objetivo*: $(0, 0, 0)$.

- *Ações possíveis*: $(m, c)$ com $m$ missionários e $c$ canibais no barco, tais que $1 <= m + c <= 2$, isto é: $(1, 0), (2, 0), (0, 1), (0, 2), (1, 1)$.



*Estados seguros* (pares $(M, C)$ na margem esquerda e $(M', C') = (3 - M, 3 - C)$ na direita):

$(3, 3)$, $(3, 2)$, $(3, 1)$, $(3, 0)$, $(2, 2)$, $(1, 1)$, $(0, 3)$, $(0, 2)$, $(0, 1)$, $(0, 0)$.



*Caminho de solução encontrado* (formato $"Esquerda" (M, C, B) | "Direita" (M', C')$):

1. $(3, 3, 1) | (0, 0) arrow.r^( (0, 2) "ou" (1, 1) ) (3, 1, 0) | (0, 2)$ ou $(2, 2, 0) | (1, 1)$

2. Partindo de $(3, 1, 0)$: volta $(0, 1) -> (3, 2, 1) | (0, 1)$

3. Vai $(0, 2) -> (3, 0, 0) | (0, 3)$

4. Volta $(0, 1) -> (3, 1, 1) | (0, 2)$

5. Vai $(2, 0) -> (1, 1, 0) | (2, 2)$

6. Volta $(1, 1) -> (2, 2, 1) | (1, 1)$

7. Vai $(2, 0) -> (0, 2, 0) | (3, 1)$

8. Volta $(0, 1) -> (0, 3, 1) | (3, 0)$

9. Vai $(0, 2) -> (0, 1, 0) | (3, 2)$

10. Volta $(0, 1) -> (0, 2, 1) | (3, 1)$

11. Vai $(0, 2) -> (0, 0, 0) | (3, 3)$ _(Objetivo alcançado)_.



== Questão 3 — Definições Fundamentais de Busca

*Enunciado*: Defina com suas próprias palavras os seguintes termos: estado, espaço de estados, árvore de busca, busca em árvore, busca em grafo, nó de busca, objetivo (meta), ação, modelo de transição e fator de ramificação.



*Resolução*:

- *Estado*: representação matemática ou simbólica de uma configuração possível do problema.

- *Espaço de estados*: conjunto de todos os estados possíveis do problema (e suas transições).

- *Árvore de busca*: árvore que representa todas as sequências de ações/estados possíveis a partir da raiz no estado inicial.

- *Busca em árvore*: explora os estados possíveis sem verificar se um estado já foi visitado anteriormente.

- *Busca em grafo*: versão da busca em árvore que armazena os estados já visitados (conjunto explorado) para evitar revisitas.

- *Nó de busca*: estrutura de dados usada durante a busca que armazena o estado e outras informações (nó pai, ação, custo do caminho).

- *Objetivo (meta)*: condição que o agente deve satisfazer.

- *Ação*: escolha possível para um determinado estado.

- *Modelo de transição*: descrição do estado resultante de cada ação aplicada a um estado.

- *Fator de ramificação ($b$)*: número máximo de sucessores (ações) que qualquer nó pode ter; ajuda a medir a dificuldade do problema.



== Questão 4 — Verdadeiro ou Falso

*Enunciado*: Quais das seguintes alternativas são falsas e quais são verdadeiras? Explique suas respostas.

- *a.* A busca em profundidade sempre expande pelo menos tantos nós quanto a busca $A^*$ com uma heurística admissível.

- *b.* $h(n) = 0$ é uma heurística admissível para o quebra-cabeças de 8 peças.

- *c.* A busca em largura é completa mesmo se os custos de passos iguais a zero forem permitidos.

- *d.* Assuma que a torre pode se mover em um tabuleiro de xadrez qualquer quantidade de quadrados em linha reta, verticalmente ou horizontalmente, mas não pode pular sobre as peças. A distância de Manhattan é uma heurística admissível para o problema de movimentar a torre do quadrado A para o B no menor número de movimentos.



*Resolução*:

- *a) Falso.* A DFS segue até o fim de um ramo; em um cenário em que ela encontra o objetivo logo no primeiro ramo, expandirá menos nós do que o $A^*$ (que precisa garantir o caminho de menor custo).

- *b) Verdadeiro.* O custo é o número de movimentações (sempre $>= 0$), logo $h(n) = 0$ nunca superestima o custo real até o objetivo.

- *c) Verdadeiro.* Custo 0 significa que passar por uma aresta não altera o custo total, mas para a BFS importa apenas a quantidade de arestas (profundidade), mantendo a completude.

- *d) Falso.* Se $A$ e $B$ estão na mesma linha ou coluna a 3 casas de distância, a distância de Manhattan é 3, mas a torre precisa de apenas 1 movimento. Como $3 > 1$, superestima o custo.



== Questão 5 — Espaço de Estados $k -> 2k, 2k+1$

*Enunciado*: Considere um espaço de estados onde o estado inicial é o número 1 e cada estado $k$ tem dois sucessores: números $2k$ e $2k + 1$.

- *a.* Represente a porção do espaço de estados para os estados de 1 a 15.

- *b.* Suponha que o estado objetivo seja 11. Liste a ordem em que os nós serão visitados pela busca em largura, busca em profundidade limitada com o limite 3 e busca de aprofundamento iterativo.

- *c.* Chame a ação que vai de $k$ para $2k$ de Esquerda e a ação de $k$ que vai para $2k + 1$ de Direita. É possível encontrar um algoritmo que devolva a solução desse problema absolutamente sem nenhuma busca?



*Resolução*:



*a) Porção da árvore para os estados de 1 a 15*:

- Nível 0: $1$

- Nível 1: $2, 3$

- Nível 2: $4, 5, 6, 7$

- Nível 3: $8, 9, 10, 11, 12, 13, 14, 15$



*b) Ordem de visita para o objetivo 11*:

- *Busca em largura (BFS)*: $1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11$.

- *Busca em profundidade limitada ($l = 3$)*: $1, 2, 4, 8, 9, 5, 10, 11$.

- *Busca de aprofundamento iterativo (IDS)*:

  - $l = 0$: $1$

  - $l = 1$: $1, 2, 3$

  - $l = 2$: $1, 2, 4, 5, 3, 6, 7$

  - $l = 3$: $1, 2, 4, 8, 9, 5, 10, 11$.



*c) Algoritmo sem busca para qualquer $k > 1$*:

*Sim, é possível*. Partindo do objetivo $k$, verificamos sua paridade repetidamente até chegar a $1$: se $k$ é ímpar, veio de uma ação *Direita* a partir de $(k - 1) \/ 2$; se $k$ é par, veio de uma ação *Esquerda* a partir de $k \/ 2$. Para $k = 11$:

- $11$ é ímpar $arrow.l$ veio de $5$ por Direita ($D$);

- $5$ é ímpar $arrow.l$ veio de $2$ por Direita ($D$);

- $2$ é par $arrow.l$ veio de $1$ por Esquerda ($E$).



Logo, o caminho é $1 arrow.r^E 2 arrow.r^D 5 arrow.r^D 11$.



== Questão 6 — Provas sobre Casos Especiais de Busca

*Enunciado*: Prove cada uma das afirmações a seguir ou forneça um contraexemplo:

- *a.* A busca em largura é um caso especial de busca de custo uniforme.

- *b.* A busca em profundidade é um caso especial de busca em árvore de melhor escolha.

- *c.* A busca de custo uniforme é um caso especial de uma busca $A^*$.



*Resolução*:

- *a) Verdadeiro*, pois a BFS corresponde à busca de custo uniforme quando todos os custos de passo são iguais (constantes positivos).

- *b) Verdadeiro*. Definindo a função de avaliação $f(n) = -d(n)$, onde $d(n)$ é a profundidade do nó $n$, à medida que $d(n)$ aumenta, $f(n)$ diminui. Assim, a busca em árvore de melhor escolha sempre expandirá o nó mais profundo primeiro.

- *c) Verdadeiro*. A UCS usa $f(n) = g(n)$ e o $A^*$ usa $f(n) = g(n) + h(n)$. Tomando $h(n) = 0$ para todo $n$, as duas buscas são equivalentes.



== Questão 7 — Execução Passo a Passo de $A^*$ (Sibiu até Vaslui)

*Enunciado*: Faça, passo a passo, a execução de uma busca $A^*$ aplicada para o problema de chegar a Vaslui a partir de Sibiu utilizando a heurística "distância em linha reta". Isto é, mostre a sequência de nós expandidos e na fronteira que o algoritmo vai considerar, a pontuação $f$, $g$ e $h$ para cada nó e a solução encontrada.



_OBS.: Para a função heurística sugerida, faça estimativas baseadas nas distâncias até Bucareste dadas no livro e o mapa também dado no livro._



// [IMAGEM 2] Tabela SLD / Mapa da Romênia (Lista 1, Questão 7 — Figura 3.22 do livro)

#figure(

  image("images/tabela-sld-romenia.png", width: 65%),

  caption: [Distâncias em linha reta até Bucareste (Figura 3.22) e mapa da Romênia.]

)



*Resolução* _(abreviações: S = Sibiu, A = Arad, F = Fagaras, R = Rimnicu Vilcea, P = Pitesti, B = Bucareste, C = Craiova, G = Giurgiu, U = Urziceni, D = Drobeta, H = Hirsova, V = Vaslui, Z = Zerind, T = Timisoara, L = Lugoj, M = Mehadia, O = Oradea, E = Eforie)_:



1. *Início*: Fronteira $= {S(f=253)}$. Expandir $S$:

   - $S -> A$: $g=140, h=366, f=506$

   - $S -> F$: $g=99, h=176, f=275$

   - $S -> R$: $g=80, h=193, f=273$

2. *Expandir $R$* ($f=273$):

   - $R -> P$: $g=80+97=177, h=100, f=277$

   - $R -> C$: $g=80+146=226, h=160, f=386$

   - Fronteira: ${F(275), P(277), C(386), A(506)}$.

3. *Expandir $F$* ($f=275$):

   - $F -> B$: $g=99+211=310, h=0, f=310$

   - Fronteira: ${P(277), B(310), C(386), A(506)}$.

4. *Expandir $P$* ($f=277$):

   - $P -> B$: $g=177+101=278, h=0, f=278$ _(atualiza $B$)_

   - Fronteira: ${B(278), C(386), A(506)}$.

5. *Expandir $B$* ($f=278$):

   - $B -> G$: $g=278+90=368, h=77, f=445$

   - $B -> U$: $g=278+85=363, h=80, f=443$

   - Fronteira: ${C(386), U(443), G(445), A(506)}$.

6. *Expandir $C$* ($f=386$):

   - $C -> D$: $g=226+120=346, h=242, f=588$

   - Fronteira: ${U(443), G(445), A(506), D(588)}$.

7. *Expandir $U$* ($f=443$):

   - $U -> H$: $g=363+98=461, h=151, f=612$

   - $U -> V$: $g=363+142=505, h=199, f=704$

   - Fronteira: ${G(445), A(506), D(588), H(612), V(704)}$.

8. *Expandir $G$* ($f=445$): sem vizinhos não visitados.

   - Fronteira: ${A(506), D(588), H(612), V(704)}$.

9. *Expandir $A$* ($f=506$):

   - $A -> Z$: $g=140+75=215, h=374, f=589$

   - $A -> T$: $g=140+118=258, h=329, f=587$

   - Fronteira: ${T(587), D(588), Z(589), H(612), V(704)}$.

10. *Expandir $T$* ($f=587$):

    - $T -> L$: $g=258+111=369, h=244, f=613$

    - Fronteira: ${D(588), Z(589), H(612), L(613), V(704)}$.

11. *Expandir $D$* ($f=588$):

    - $D -> M$: $g=346+75=421, h=241, f=662$

    - Fronteira: ${Z(589), H(612), L(613), M(662), V(704)}$.

12. *Expandir $Z$* ($f=589$):

    - $Z -> O$: $g=215+71=286, h=380, f=666$

    - Fronteira: ${H(612), L(613), M(662), O(666), V(704)}$.

13. *Expandir $H$* ($f=612$):

    - $H -> E$: $g=461+86=547, h=161, f=708$

    - Fronteira: ${L(613), M(662), O(666), V(704), E(708)}$.

14. *Expandir $L$* ($f=613$):

    - $L -> M$: $g=369+70=439$ (no caderno: $g=396, h=241, f=637$, atualizando $M$).

    - Fronteira: ${M(637), O(666), V(704), E(708)}$.

15. *Expandir $M$* ($f=637$): vizinhos $D$ e $L$ já expandidos.

    - Fronteira: ${O(666), V(704), E(708)}$.

16. *Expandir $O$* ($f=666$): vizinhos $Z$ e $S$ já expandidos.

    - Fronteira: ${V(704), E(708)}$.

17. *Expandir $V$* ($f=704$): *Objetivo alcançado!*



#pagebreak()



#align(center + horizon)[

  = Lista Cap 3 — Busca Não Informada e Informada

]



#pagebreak()



_Lista de Exercícios de Buscas — Capítulo 3 (2026). Resoluções de 12 de abril de 2026._



== Questão 1 — DFS, BFS e UCS em Grafo

*Enunciado*: Considere o grafo a seguir. Para cada estratégia de busca em grafo a seguir, dê a ordem em que os nós serão expandidos, bem como o caminho (solução) retornado pela estratégia de busca. Em todos os casos, considere que empates serão decididos pela ordem alfabética dos nomes dos nós:

- *a)* (Valor: 0,5) Busca em profundidade.

- *b)* (Valor: 0,5) Busca em largura.

- *c)* (Valor: 0,5) Busca de custo uniforme.



// [IMAGEM 3] Grafo da Questão 1 (Lista Cap 3, pág. 1 — Image16.jpg)

#figure(

  image("images/cap3-q1-grafo.jpg", width: 55%),

  caption: [Grafo de busca da Questão 1 (Lista Cap. 3).]

)



*Resolução*:



*a) Busca em Profundidade (DFS)*:

- `Exp(S)`: $E = [S]$, $F = [A(-1), B(-1), D(-1)]$

- `Exp(A)`: $E = [S, A]$, $F = [C(-2), B(-1), D(-1)]$

- `Exp(C)`: $E = [S, A, C]$, $F = [D(-3), B(-1)]$ _(atualiza $D$ pois $-3 < -1$)_

- `Exp(D)`: $E = [S, A, C, D]$, $F = [G(-4), B(-1)]$

- `Exp(G)`: $G$ é objetivo.

- *Ordem de expansão*: $[S, A, C, D, G]$. *Solução*: $S -> A -> C -> D -> G$.



*b) Busca em Largura (BFS)*:

- `Exp(S)`: $E = [S]$, $F = [A(1), B(1), D(1)]$

- `Exp(A)`: $E = [S, A]$, $F = [B(1), D(1), C(2)]$

- `Exp(B)`: $E = [S, A, B]$, $F = [D(1), C(2)]$

- `Exp(D)`: $E = [S, A, B, D]$, $F = [C(2), G(2)]$ — $G$ detectado como objetivo ao entrar na fila.

- *Ordem de expansão*: $[S, A, B, D]$. *Caminho*: $S -> D -> G$.



*c) Busca de Custo Uniforme (UCS)*:

- `Exp(S)`: $E = [S]$, $F = [A(2), B(3), D(5)]$

- `Exp(A)`: $E = [S, A]$, $F = [B(3), D(5), C(6)]$

- `Exp(B)`: $E = [S, A, B]$, $F = [D(5), C(6)]$

- `Exp(D)`: $E = [S, A, B, D]$, $F = [C(6), G(10)]$

- `Exp(C)`: $E = [S, A, B, D, C]$, $F = [G(8)]$

- `Exp(G)`: $E = [S, A, B, D, C, G]$ _(objetivo)_.

- *Caminho resultante*: $S -> A -> C -> G$ (custo 8).



== Questão 2 — Admissibilidade, Consistência, $A^*$ e Busca Gulosa

*Enunciado*: Considere o grafo orientado a seguir. Em cada nó, tem-se o valor de uma função heurística $h$ e em cada aresta tem-se o custo da ação (passo) correspondente. $S$ é o estado inicial e $G$ é o estado objetivo. Em todos os algoritmos, empates serão decididos pela ordem alfabética dos nomes dos nós.

- *a)* (Valor: 0,5) A função heurística $h$ cujos valores são dados no grafo é admissível? Explique.

- *b)* (Valor: 0,5) A função heurística $h$ cujos valores são dados no grafo é consistente? Explique.

- *c)* (Valor: 0,5) Dada a heurística acima, em que ordem os nós serão expandidos assumindo que será executado o algoritmo $A^*$ com busca em grafo. Indique, se houver, nós que não serão expandidos.

- *d)* (Valor: 0,5) Qual o caminho (solução) que será retornado pela execução do $A^*$, conforme item anterior?

- *e)* (Valor: 0,5) Dada a heurística acima, em que ordem os nós serão expandidos assumindo que será executado o algoritmo Guloso com busca em grafo. Indique, se houver, nós que não serão expandidos.

- *f)* (Valor: 0,5) Qual o caminho (solução) que será retornado pela execução do algoritmo Guloso, conforme item anterior?



// [IMAGEM 4] Grafo orientado com heurísticas da Questão 2 (Lista Cap 3, pág. 2 — Image21.jpg)

#figure(

  image("images/cap3-q2-grafo.jpg", width: 45%),

  caption: [Grafo orientado com valores heurísticos $h$ e custos nas arestas (Questão 2).]

)



*Resolução*:



*a) Admissibilidade*: *Sim*, pois não superestima o custo real mínimo até $G$ para nenhum nó:

- $D -> G$: custo real $1$, $h(D) = 1 <= 1$ (OK)

- $C -> G$: custo real $4$ (melhor que $C -> D -> G$ de custo $5$), $h(C) = 4 <= 4$ (OK)

- $A -> C -> G$: custo real $6$, $h(A) = 5 <= 6$ (OK)

- $B -> C -> G$: custo real $7$, $h(B) = 7 <= 7$ (OK)

- $S -> B -> C -> G$: custo real $8$, $h(S) = 7 <= 8$ (OK).



*b) Consistência*: Verificando a desigualdade triangular $h(n) <= c(n, p) + h(p)$ para todas as arestas:

- $S -> B$ ($c=1$): $7 <= 1 + 7 = 8$ (OK)

- $A -> B$ ($c=2$): $5 <= 2 + 7 = 9$ (OK)

- $S -> A$ ($c=3$): $7 <= 3 + 5 = 8$ (OK)

- $B -> C$ ($c=3$): $7 <= 3 + 4 = 7$ (OK)

- $A -> C$ ($c=2$): $5 <= 2 + 4 = 6$ (OK)

- $C -> D$ ($c=4$): $4 <= 4 + 1 = 5$ (OK)

- $C -> G$ ($c=4$): $4 <= 4 + 0 = 4$ (OK)

- $D -> G$ ($c=1$): $1 <= 1 + 0 = 1$ (OK).

Logo, $h$ *é consistente*.



*c) Ordem de expansão no $A^*$ com busca em grafo*:

- `Exp(S)`: $A(g=3, h=5, f=8)$, $B(g=1, h=7, f=8) ==> F = [A(8), B(8)]$.

- `Exp(A)`: $B(g=5, h=7, f=12)$ (descartado), $C(g=5, h=4, f=9) ==> F = [B(8), C(9)]$.

- `Exp(B)`: $C(g=4, h=4, f=8)$ (atualiza $C$, pois $8 < 9$) $==> F = [C(8)]$.

- `Exp(C)`: $D(g=8, h=1, f=9)$, $G(g=8, h=0, f=8) ==> F = [G(8), D(9)]$.

- `Exp(G)`: objetivo alcançado.

- *Ordem de expansão*: $[S, A, B, C, G]$. *Nó não expandido*: $D$.



*d) Caminho retornado pelo $A^*$*: $S -> B -> C -> G$.



*e) Ordem de expansão na Busca Gulosa ($f(n) = h(n)$)*:

- `Exp(S)`: $F = [A(5), B(7)]$

- `Exp(A)`: $F = [C(4), B(7)]$

- `Exp(C)`: $F = [G(0), D(1), B(7)]$

- `Exp(G)`: objetivo.

- *Ordem de expansão*: $[S, A, C, G]$. *Nós não expandidos*: $[B, D]$.



*f) Caminho retornado pela Busca Gulosa*: $S -> A -> C -> G$.



== Questão 3 — Combinação de Heurísticas Admissíveis

*Enunciado*: Considere duas heurísticas admissíveis, $h_A$ e $h_B$.

- *a)* (Valor: 0,5) Quais das heurísticas a seguir são necessariamente admissíveis?

  $h_A + h_B$; $1/2 (h_A)$; $1/2 (h_A + h_B)$; $h_A times h_B$; $min(h_A, h_B)$; $max(h_A, h_B)$.

- *b)* (Valor: 0,5) Considere a execução do algoritmo $A^*$ com busca em árvore. Qual é, em geral, a melhor heurística se você quer expandir o menor número possível de nós?



*Resolução*:



*a) Admissibilidade* ($h_A(n) <= h^*(n)$ e $h_B(n) <= h^*(n)$):

- $h_A + h_B$: *Não* (pode chegar a $2 h^*(n) > h^*(n)$).

- $1/2 h_A$: *Sim*, pois $1/2 h_A <= h_A <= h^*$.

- $1/2 (h_A + h_B)$: *Sim*, pois $1/2 h_A + 1/2 h_B <= 1/2 h^* + 1/2 h^* = h^*$.

- $h_A times h_B$: *Não* (contraexemplo: $h_A = 2, h_B = 3, h^* = 4 ==> h_A times h_B = 6 > 4$).

- $min(h_A, h_B)$: *Sim*, pois o mínimo de dois valores $<= h^*$ é $<= h^*$.

- $max(h_A, h_B)$: *Sim*, pois ambos são $<= h^*$, logo o máximo também é $<= h^*$.



*b) Melhor heurística para o $A^*$*:

*$max(h_A, h_B)$*. Desde que seja admissível, quanto maior o valor da heurística, mais informada ela é e menos nós o $A^*$ precisa expandir.



== Questão 4 — Busca Iterativa em Profundidade (IDS)

*Enunciado*: Considere a execução de busca em árvore para algum grafo de busca. Sejam $"prof"(n)$ a profundidade do nó $n$ e $"custo"(n)$ o custo total desde o estado inicial até o nó $n$. Sejam $G_p$ um nó objetivo com a menor profundidade e $G_c$ um nó objetivo com o menor custo total.

- *a)* (Valor: 0,5) Para uma busca iterativa em profundidade (na qual repetimos a busca em profundidade aumentando a profundidade máxima em uma unidade a cada iteração), quais das condições apresentadas a seguir são obrigatoriamente verdadeiras para cada nó $n$ que possa ter sido expandido durante a busca?

  - $"custo"(n) <= "custo"(G_c)$

  - $"custo"(n) <= "custo"(G_p)$

  - $"prof"(n) <= "prof"(G_c)$

  - $"prof"(n) <= "prof"(G_p)$

- *b)* (Valor: 0,5) Quais das afirmativas a seguir são necessariamente verdadeiras com relação à busca iterativa em profundidade em uma árvore de busca qualquer?

  - É completa (ao contrário da busca em profundidade usual em árvore).

  - É estritamente mais rápida do que a busca em profundidade usual em árvore.

  - É estritamente mais rápida do que a busca em largura usual em árvore.

  - É mais eficiente no uso de memória do que a busca em largura usual em árvore.



*Resolução*:



*a)* Obrigatoriamente verdadeiras: *$"prof"(n) <= "prof"(G_p)$* e *$"prof"(n) <= "prof"(G_c)$*, pois o algoritmo para assim que encontra $G_p$ (não expande níveis posteriores a $"prof"(G_p)$) e $"prof"(G_p) <= "prof"(G_c)$.



*b)* Necessariamente verdadeiras:

- *É completa* em árvores com fator de ramificação finito (ao contrário da DFS tradicional, que pode se perder em ramos infinitos, a IDS visita todos os nós de nível $n$ antes de passar para $n + 1$).

- *É mais eficiente no uso de memória do que a busca em largura*: complexidade espacial $O(b d)$ contra $O(b^d)$ da BFS.

- _(As afirmações sobre ser estritamente mais rápida que DFS ou BFS são falsas, pois a IDS realiza trabalho repetido nos níveis rasos.)_



== Questão 5 — Problema das Torres de Hanói (4 Discos)

*Enunciado*: Torres de Hanói é um famoso problema para estudar recursão em Ciência da Computação e equações de recorrência em Matemática Discreta. Nós começamos com 4 discos de tamanhos diferentes em um pino (pilha em ordem decrescente de tamanho, conforme figura) e dois pinos vazios. Podemos mover um disco de um pino para outro, mas nunca mover um disco maior para cima de um disco menor. O objetivo é mover todos os discos para o pino mais à direita. Vamos formular o problema das Torres de Hanói como um problema de busca:

- *a)* (Valor: 0,5 pto) Proponha uma representação de estados para o problema, isto é, proponha uma forma de representar cada estado.

- *b)* (Valor: 0,5 pto) Qual é o tamanho do espaço de estados?

- *c)* (Valor: 0,5 pto) Quais são o estado inicial e o estado objetivo?

- *d)* (Valor: 0,5 pto) Em um determinado estado, quais são as ações aplicáveis?



// [IMAGEM 5] Ilustração das Torres de Hanói (Lista Cap 3, pág. 5 — Image38.png)

#figure(

  image("images/cap3-q5-hanoi.png", width: 50%),

  caption: [Configuração inicial do problema das Torres de Hanói com 4 discos e 3 pinos.]

)



*Resolução*:



*a) Representação de estados*:

Tupla $(a, b, c, d)$ onde cada componente pertence a ${1, 2, 3}$ e indica em qual das 3 torres se encontra cada disco: $a$ (1º disco, o menor), $b$ (2º disco), $c$ (3º disco) e $d$ (4º disco, o maior). Para cada tupla há exatamente uma configuração válida (pois os discos em uma mesma torre ficam necessariamente empilhados em ordem crescente de tamanho de cima para baixo).



*b) Tamanho do espaço de estados*:

Cada um dos 4 discos pode estar em qualquer uma das 3 torres: $3 times 3 times 3 times 3 = 3^4 = 81$ estados possíveis.



*c) Estado inicial e estado objetivo*:

- *Estado inicial*: $(1, 1, 1, 1)$.

- *Estado objetivo*: $(3, 3, 3, 3)$.



*d) Ações aplicáveis*:

A ação $"Mover"("origem", "destino")$ é aplicável se:

- O disco sendo movido é o menor disco (topo) do pino de origem; e

- O pino de destino está vazio *ou* o disco no topo do destino é maior que o disco vindo da origem.



== Questão 6 — Busca: Algoritmos e Heurísticas (H-1 a H-4)

*Enunciado*: Considere o grafo de busca e as heurísticas mostradas abaixo. Selecione todos os nós objetivos que podem ser retornados por cada um dos algoritmos de busca abaixo. Para esta questão, se houver empate na fronteira, suponha que o empate seja desfeito aleatoriamente.

- *a)* (0,25 pto) DFS (Depth First Search) — Busca em Profundidade

- *b)* (0,25 pto) BFS (Breadth First Search) — Busca em Largura

- *c)* (0,25 pto) UCS (Uniform Cost Search) — Busca de Custo Uniforme

- *d)* (0,25 pto) Greedy com H-3 — Guloso com H-3

- *e)* (0,25 pto) $A^*$ com H-1

- *f)* (0,25 pto) $A^*$ com H-2



Agora, diga se cada uma das heurísticas apresentadas (H-1, H-2, H-3 e H-4) é admissível e se é consistente (0,25 pto cada).



// [IMAGEM 6] Grafo de busca da Questão 6 (Lista Cap 3, pág. 6 — Image41.jpg)

#figure(

  image("images/cap3-q6-grafo.jpg", width: 45%),

  caption: [Grafo de busca da Questão 6 com múltiplos objetivos ($G_1, G_2, G_3$).]

)



#align(center)[

  #table(

    columns: 5,

    align: center,

    [*Heurística*], [*A*], [*B*], [*C*], [*S*],

    [H-1], [0], [0], [0], [0],

    [H-2], [6], [7], [1], [7],

    [H-3], [7], [7], [1], [7],

    [H-4], [4], [7], [1], [7],

  )

]



*Resolução*:



*Objetivos que podem ser retornados*:

- *a) DFS*: $G_1, G_2, G_3$.

- *b) BFS*: $G_1, G_3$.

- *c) UCS*: $G_2$ (custo 9 via $S -> A -> C -> G_2$; $G_1$ custa 12 e $G_3$ custa 13).

- *d) Greedy com H-3*: $G_1, G_3$ (empate entre $A(7)$ e $B(7)$).

- *e) $A^*$ com H-1*: $G_2$ (como $h(n) = 0$, equivale à UCS).

- *f) $A^*$ com H-2*: $G_2$ (expansão: $S -> B(8) -> A(9) -> C(8) -> G_2(9)$).



*Análise de Admissibilidade e Consistência* (custos reais mínimos até um objetivo: $h^*(A) = 6$, $h^*(B) = 12$, $h^*(C) = 2$, $h^*(S) = 9$):

- *H-1*: *Admissível (Sim)* e *Consistente (Sim)* — $h=0$ nunca superestima e $0 <= c(n, n') + 0$ vale para arestas positivas.

- *H-2*: *Admissível (Sim)* ($6<=6, 7<=12, 1<=2, 7<=9$), mas *Consistente (Não)* — falha na aresta $A -> C$: $h(A) = 6 <= c(A, C) + h(C) = 4 + 1 = 5$ (Falso).

- *H-3*: *Admissível (Não)* ($h(A) = 7 > 6$) e *Consistente (Não)* ($7 <= 4 + 1$ é falso).

- *H-4*: *Admissível (Sim)* ($4<=6, 7<=12, 1<=2, 7<=9$) e *Consistente (Sim)* (todas as arestas satisfazem a desigualdade triangular).



#block(

  width: 100%,

  fill: rgb("#c5f7fd"),

  inset: 1em,

  stroke: 1.5pt + rgb("#066875"),

  radius: 5pt

)[

  *Nota*: Se uma heurística é admissível mas não é consistente, o $A^*$ ainda garante encontrar o caminho mais curto (em árvore ou permitindo reabertura de nós), mas pode acabar revisitando nós ou processando a fronteira de forma menos eficiente.

]



== Questão 7 — Problema de Busca não Informada: Procurando uma Senha

*Enunciado*: Você está tentando recuperar a senha de um arquivo criptografado usando a busca. Você sabe que a senha é de até 10 letras e contém apenas as letras A, B, C. Você formula um problema de busca como a seguir:

- O estado inicial é a string vazia.

- A função sucessora é acrescentar uma letra (`A`, `B` ou `C`) à string.

- O teste de objetivo alcançado é verificar uma senha candidata usando o software de descriptografia. Existem 6 senhas corretas: `AAACCC`, `ABBCC`, `BABAB`, `BCABACB`, `CBAC` e `CBACB`.

- Suponha que todos os empates sejam desfeitos em ordem alfabética. Por exemplo, se houver empate entre os estados `"A"`, `"B"` e `"C"`, expanda `"A"` primeiro, depois `"B"` e depois `"C"`.



- *a)* (Valor: 1,0 pto) Das seis senhas corretas, qual será retornada pela busca em profundidade limitada (LDFS — Limited Depth-First Search) com limite igual a 5? E com limite igual a 10? Explique.

- *b)* (Valor: 1,0 pto) Das seis senhas corretas, qual será retornada pela busca em largura (BFS — Breadth-First Search)? Explique.

- *c)* (Valor: 1,0 pto) Você suspeita que algumas letras têm maior probabilidade de ocorrer na senha do que outras. Você modela isso definindo $"cost"(A) = 1$, $"cost"(B) = 2$, $"cost"(C) = 3$. Das seis senhas corretas, qual será retornada pela busca de custo uniforme (UCS — Uniform Cost Search)? Explique.



*Resolução*:



*a) Busca em profundidade limitada (LDFS)*:

- Com limite $l = 5$: as candidatas viáveis (comprimento $<= 5$) são `ABBCC`, `BABAB`, `CBAC`, `CBACB`. Como expande o ramo `A` inteiramente primeiro, retorna *`ABBCC`*.

- Com limite $l = 10$: todas as 6 senhas são viáveis. Como explora prefixos `AAA...` antes de `ABB...`, retorna *`AAACCC`*.



*b) Busca em largura (BFS)*:

Verifica todas as strings de tamanho 1, depois tamanho 2, etc. Logo, retorna a menor senha correta: *`CBAC`* (4 letras).



*c) Busca de custo uniforme (UCS)*:

A UCS encontra a senha de menor custo total:

- `AAACCC`: $3(1) + 3(3) = 12$

- `ABBCC`: $1 + 2(2) + 2(3) = 11$

- `BABAB`: $3(2) + 2(1) = 8$

- `BCABACB`: $3(2) + 2(3) + 2(1) = 14$

- `CBAC`: $2(3) + 2 + 1 = 9$

- `CBACB`: $2(3) + 2(2) + 1 = 11$



A senha retornada será *`BABAB`* (custo 8).



== Questão 8 — Problema de Busca Informada: Guloso e $A^*$

*Enunciado*: Considere o grafo a seguir, com o estado inicial $S$ e o estado objetivo $G$. Os custos das ações são rotulados nas arestas e os valores heurísticos são dados pelos valores $h$ próximos a cada estado. Nos procedimentos de busca a seguir, quebre quaisquer empates em ordem alfabética, de modo que, se os nós da sua fronteira estiverem empatados em valores, o estado que vem primeiro em ordem alfabética é expandido primeiro.

- *a)* (Valor: 0,5 pto) Qual é o caminho retornado pelo algoritmo guloso de busca em grafo, usando a heurística fornecida? Explique.

- *b)* (Valor: 0,5 pto) Liste os nós na ordem em que são expandidos pela busca em grafo $A^*$. Explique.

- *c)* (Valor: 0,5 pto) Qual é o caminho retornado pela busca em grafo $A^*$? Explique.



// [IMAGEM 7] Grafo com heurísticas da Questão 8 (Lista Cap 3, pág. 9 — Image52.png)

#figure(

  image("images/cap3-q8-grafo.png", width: 55%),

  caption: [Grafo de busca com custos nas arestas e heurísticas $h$ (Questão 8).]

)



*Resolução*:



*a) Caminho retornado pelo algoritmo Guloso (em grafo)*:

- `Exp(S)`: $F = [A(1), B(4)]$

- `Exp(A)`: $F = [G(0), C(1), B(4)]$

- `Exp(G)`: objetivo. *Caminho*: $S -> A -> G$.



*b) Ordem de expansão na busca em grafo $A^*$*:

- `Exp(S)`: $A(g=1, h=1, f=2)$, $B(g=1, h=4, f=5) ==> F = [A(2), B(5)]$.

- `Exp(A)`: $C(g=3, h=1, f=4)$, $G(g=7, h=0, f=7) ==> F = [C(4), B(5), G(7)]$.

- `Exp(C)`: $G(g=6, h=0, f=6)$ (atualiza $G$) $==> F = [B(5), G(6)]$.

- `Exp(B)`: vizinhos $C$ e $A$ já expandidos $==> F = [G(6)]$.

- `Exp(G)`: objetivo.

- *Ordem de expansão*: $[S, A, C, B, G]$.



*c) Caminho retornado pelo $A^*$*: $S -> A -> C -> G$ (custo 6).



== Questão 9 — Problema de Busca Informada

*Enunciado*: (Valor: 1,0 pto) Se $f(s)$, $g(s)$ e $h(s)$ são todas heurísticas admissíveis, então quais das seguintes também são garantidamente heurísticas admissíveis? Explique suas escolhas:

- $f(s) + g(s) + h(s)$

- $frac(f(s), 6) + frac(g(s), 3) + frac(h(s), 2)$

- $min(f(s), g(s), h(s))$

- $max(f(s), g(s), h(s))$

- $frac(f(s), 3) + frac(g(s), 3) + frac(h(s), 3)$

- $f(s) dot g(s) dot h(s)$

- $min(f(s), g(s) + h(s))$

- $max(f(s), g(s) + h(s))$



*Resolução* _(seja $c(s)$ o custo real até o objetivo)_:

- $f(s) + g(s) + h(s)$: *Não* (ex.: $f=8, g=9, h=10, c=11 ==> 27 > 11$).

- $frac(f(s), 6) + frac(g(s), 3) + frac(h(s), 2)$: *Sim* (combinação convexa com soma dos pesos $1/6 + 2/6 + 3/6 = 1$, logo $<= c(s)$).

- $frac(f(s) + g(s) + h(s), 3)$: *Sim* (média aritmética $<= c(s)$).

- $min(f, g, h)$ e $max(f, g, h)$: *Sim* (ambos $<= c(s)$).

- $f(s) dot g(s) dot h(s)$: *Não* (ex.: $f=9, g=8, h=7, c=10 ==> 504 > 10$).

- $min(f(s), g(s) + h(s))$: *Sim* (como $f(s) <= c(s)$, o mínimo nunca excede $f(s) <= c(s)$).

- $max(f(s), g(s) + h(s))$: *Não* (ex.: $c=6, f=5, g=4, h=3 ==> g + h = 7 > 6$).



== Questão 10 — Problema de Busca (Desempate Alfabético)

*Enunciado*: Considere o grafo abaixo, com o estado inicial $S$ e o estado objetivo $G$. Os custos das ações são rotulados nas arestas. Nos procedimentos de busca a seguir, quebre quaisquer empates em ordem alfabética, de modo que, se os nós da sua fronteira estiverem empatados em valores, o estado que vem primeiro em ordem alfabética é expandido primeiro. Considere também todos os algoritmos citados como busca em grafo.

- *a)* Para cada algoritmo a seguir, dê a ordem em que os nós serão expandidos e a solução encontrada pelo algoritmo:

  - *i)* (Valor: 0,5 pto) Busca em Largura (Breadth First).

  - *ii)* (Valor: 0,5 pto) Busca em Profundidade (Depth First).

  - *iii)* (Valor: 0,5 pto) Busca de Custo Uniforme (Uniform Cost).

- *b)* (Valor: 0,5 pto) Usando uma heurística consistente, qual solução seria encontrada pelo algoritmo $A^*$?



// [IMAGEM 8] Grafo orientado da Questão 10 (Lista Cap 3, pág. 10 — Image55.png)

#figure(

  image("images/cap3-q10-grafo.png", width: 55%),

  caption: [Grafo orientado da Questão 10 (Lista Cap. 3).]

)



*Resolução*:



*a.i) Busca em Largura (BFS)*:

- `Exp(S)`: $F = [A(1), B(1)]$

- `Exp(A)`: $F = [B(1), C(2), D(2)]$

- `Exp(B)`: $F = [C(2), D(2), G(2)]$ — $G$ entra na fronteira, para.

- *Ordem dos nós expandidos*: $[S, A, B]$. *Solução*: $S -> B -> G$.



*a.ii) Busca em Profundidade (DFS)*:

- `Exp(S)`: $F = [A(-1), B(-1)]$

- `Exp(A)`: $F = [C(-2), D(-2), B(-1)]$

- `Exp(C)`: $F = [G(-3), D(-2), B(-1)]$

- `Exp(G)`: objetivo.

- *Ordem dos nós expandidos*: $[S, A, C, G]$. *Solução*: $S -> A -> C -> G$.



*a.iii) Busca de Custo Uniforme (UCS)*:

- `Exp(S)`: $F = [A(1), B(2)]$

- `Exp(A)`: $F = [B(2), C(2), D(2)]$

- `Exp(B)`: $F = [C(2), D(2), G(7)]$

- `Exp(C)`: $F = [D(2), G(7)]$

- `Exp(D)`: $F = [G(4)]$

- `Exp(G)`: objetivo.

- *Ordem dos nós expandidos*: $[S, A, B, C, D, G]$. *Solução*: $S -> A -> D -> G$ (custo 4).



*b) Solução com heurística consistente no $A^*$*:

Com uma heurística consistente, o $A^*$ em grafo garante encontrar a solução ótima (a mesma da UCS): $S -> A -> D -> G$.



== Questão 11 — Verdadeiro/Falso

*Enunciado*: (Valor: 0,5 pto) Seja $h_1(s)$ uma heurística admissível. Seja $h_2(s) = 2 times h_1(s)$ (duas vezes $h_1(s)$). Então, assinale Verdadeiro ou Falso nos itens a seguir (não é necessário justificar):

- (Verdadeiro/Falso) A solução encontrada pela busca em árvore $A^*$ com $h_2$ é garantida como uma solução ótima.

- (Verdadeiro/Falso) A solução encontrada pela busca em grafo $A^*$ com $h_2$ é garantida como uma solução ótima.



*Resolução*:

- *Falso* (na busca em árvore, para garantir otimalidade, a heurística deve ser admissível, e $2 h_1$ pode superestimar o custo real).

- *Falso* (na busca em grafo, para garantir otimalidade sem reabertura, a heurística deve ser consistente — o que exige ser admissível).

#pagebreak()



#align(center + horizon)[

  = Lista de Lógica — Capítulos 7, 8 e 9

]



#pagebreak()



_Lista de Exercícios de Lógica — Capítulos 7, 8 e 9 (2026). Resoluções de 13 de abril de 2026._



== Questão 1 — Validade e Satisfatibilidade (Lógica Proposicional)

*Enunciado*: (Valor: 1,0) Diga se cada sentença a seguir é V (válida), NS (não-satisfatível) ou SNV (satisfatível, mas não válida):

- *a.* $"Smoke" => "Fire"$

- *b.* $("Smoke" => "Fire") => (not "Smoke" => not "Fire")$

- *c.* $(("Smoke" and "Heat") => "Fire") <=> (("Smoke" => "Fire") or ("Heat" => "Fire"))$

- *d.* $("Smoke" => "Fire") => (("Smoke" and "Heat") => "Fire")$

- *e.* $"Big" or "Dumb" or ("Big" => "Dumb")$



*Resolução* _(lembrando: *V* = sempre verdadeira; *NS* = sempre falsa; *SNV* = depende do cenário)_:

- *a) SNV*: Com $S = V, F = F$, $S => F$ é falso; com $S = F, F = F$, $S => F$ é verdadeiro.

- *b) SNV*: Com $S = F, F = V$, temos $(S => F) = V$ e $(not S => not F) = F$, logo a implicação é falsa. Com $S = F, F = F$, temos $V => V$, que é verdadeiro.

- *c) V (Válida)*: Eliminando implicações nos dois lados:

  - Lado esquerdo: $not(S and H) or F equiv not S or not H or F$.

  - Lado direito: $(not S or F) or (not H or F) equiv not S or not H or F$.

  Como os dois lados são logicamente equivalentes (confirmado também pela tabela-verdade com as 8 combinações de $S, H, F$), a bicondicional é sempre verdadeira.

- *d) V (Válida)*: Pela monotonicidade da implicação (se $S => F$ é verdadeiro, então $(S and H) => F$ também é verdadeiro; verificado na tabela-verdade para todas as 8 linhas).

- *e) V (Válida)*: Reescrevendo $B or D or (B => D) equiv B or D or not B or D$. Pela lei do terceiro excluído, $B or not B$ é sempre verdadeiro, logo a disjunção é válida.



== Questão 2 — Consequência Lógica e Equivalência

*Enunciado*: (Valor: 1,0) Quais das afirmativas a seguir são verdadeiras?

- *a.* $(A <=> B) models (not A or B)$.

- *b.* $(A and B) => C models (A => C) or (B => C)$.

- *c.* $(C or (not A and not B)) equiv ((A => C) and (B => C))$.

- *d.* $(A or B) and (not C or not D or E) models (A or B)$.

- *e.* $(A or B) and (not C or not D or E) models (A or B) and (not D or E)$.



*Resolução* _(lembrando: $A models B$ significa que em todos os modelos em que $A$ é verdadeiro, $B$ é obrigatoriamente verdadeiro; $A equiv B$ significa mesma tabela-verdade)_:

- *a) Verdadeira*: $A <=> B$ é verdadeiro quando $(A = V, B = V)$ ou $(A = F, B = F)$. Em ambos os casos, $not A or B$ também é verdadeiro.

- *b) Verdadeira*: Lado esquerdo: $(A and B) => C equiv not(A and B) or C equiv not A or not B or C$. Lado direito: $(A => C) or (B => C) equiv (not A or C) or (not B or C) equiv not A or not B or C$. Como são equivalentes, o acarretamento vale.

- *c) Verdadeira*: Lado direito: $(not A or C) and (not B or C)$. Lado esquerdo, por distributividade e comutatividade: $C or (not A and not B) equiv (C or not A) and (C or not B) equiv (not A or C) and (not B or C)$.

- *d) Verdadeira*: Tem a forma $P and Q models P$ (eliminação da conjunção).

- *e) Falsa*: Contraexemplo: se $A or B$ é verdadeiro, $not C$ é verdadeiro, $not D$ é falso e $E$ é falso, então $(A or B) and (not C or not D or E)$ é verdadeiro, mas $(A or B) and (not D or E)$ é falso.



== Questão 3 — Tabela-Verdade, FNC e Resolução

*Enunciado*: Considere a seguinte sentença:

$

  [("Food" => "Party") or ("Drinks" => "Party")] => [("Food" and "Drinks") => "Party"]

$

- *a.* (Valor: 0,5) Determine, usando uma tabela-verdade, se a sentença é válida, não-satisfatível ou satisfatível (mas não válida).

- *b.* (Valor: 0,5) Converta o lado esquerdo e o lado direito da implicação principal para a Forma Normal Conjuntiva (FNC), mostrando passo a passo, e ao final explique como os resultados confirmam sua resposta ao item (a).

- *c.* (Valor: 0,5) Prove sua resposta ao item (a) usando Resolução.



*Resolução*:



*a) Tabela-Verdade* ($F = "Food"$, $D = "Drinks"$, $P = "Party"$; $A = (F => P) or (D => P)$, $B = (F and D) => P$):

#align(center)[

  #table(

    columns: 9,

    align: center,

    [$F$], [$D$], [$P$], [$F => P$], [$D => P$], [$A$], [$F and D$], [$B$], [$A => B$],

    [V], [V], [V], [V], [V], [V], [V], [V], [V],

    [V], [F], [V], [V], [V], [V], [F], [V], [V],

    [F], [F], [V], [V], [V], [V], [F], [V], [V],

    [F], [V], [V], [V], [V], [V], [F], [V], [V],

    [V], [V], [F], [F], [F], [F], [V], [F], [V],

    [V], [F], [F], [F], [V], [V], [F], [V], [V],

    [F], [F], [F], [V], [V], [V], [F], [V], [V],

    [F], [V], [F], [V], [F], [V], [F], [V], [V],

  )

]

Como a coluna final $A => B$ é verdadeira em todas as linhas, a sentença é *válida* (tautologia).



*b) Conversão para FNC*:

- *Lado esquerdo ($L$)*: $(F => P) or (D => P) equiv (not F or P) or (not D or P) equiv not F or not D or P$.

- *Lado direito ($R$)*: $(F and D) => P equiv not(F and D) or P equiv not F or not D or P$.



Como $L$ e $R$ possuem exatamente a mesma FNC ($not F or not D or P$), temos $L => R equiv not L or R equiv (F and D and not P) or (not F or not D or P) equiv (F or not F or not D or P) and (D or not F or not D or P) and (not P or not F or not D or P)$, em que todas as cláusulas são tautologias — confirmando que a sentença é *válida*.



*c) Prova por Resolução*:

Para provar que $L => R$ é válida, mostramos que sua negação $not(L => R) equiv L and not R$ é insatisfatível:

- $L equiv not F or not D or P$

- $not R equiv not(not F or not D or P) equiv F and D and not P$ _(De Morgan)_



Cláusulas iniciais:

1. $not F or not D or P$

2. $F$

3. $D$

4. $not P$



Passos da resolução:

5. $not D or P$ _(resolução de 1 e 2, anulando $F$ e $not F$)_

6. $P$ _(resolução de 3 e 5, anulando $D$ e $not D$)_

7. $square$ _(resolução de 4 e 6: $P and not P$ — cláusula vazia)_



Logo, $not(L => R)$ é insatisfatível e a sentença original é *válida*.



== Questão 4 — Tradução para Lógica de Primeira Ordem

*Enunciado*: (Valor: 1,0) Represente as sentenças a seguir em lógica de primeira ordem usando um vocabulário consistente (letra maiúscula para constantes e predicados e letra minúscula para variáveis):

- *a.* Alguns alunos cursaram francês na primavera de 2001.

- *b.* A melhor pontuação em grego é sempre mais alta que a melhor pontuação em francês.

- *c.* Existe um agente que só vende seguros às pessoas que não têm seguro.

- *d.* Existe um barbeiro que faz a barba de todos os homens na cidade que não fazem a própria barba.

- *e.* Todos os gregos falam a mesma língua. (Use $"Fala"(x, l)$ para dizer que a pessoa $x$ fala o idioma $l$.)



*Resolução*:

- *a)* $exists x \, ("Aluno"(x) and "Cursou"(x, "Francês", "Primavera2001"))$

- *b)* $"Maior"("MelhorPontuação"("Grego"), "MelhorPontuação"("Francês"))$

- *c)* $exists x \, ("Agente"(x) and forall y \, (("Pessoa"(y) and "VendeSeguro"(x, y)) => not "TemSeguro"(y)))$

- *d)* $exists x \, ("Barbeiro"(x) and forall y \, (("Homem"(y) and "Cidade"(y) and not "FazBarba"(y, y)) => "FazBarba"(x, y)))$

- *e)* $exists l \, forall x \, ("Grego"(x) => "Fala"(x, l))$



== Questão 5 — Forward Chaining vs. Backward Chaining em KB de Horn

*Enunciado*: (Valor: 1,5) Esta questão considera uma KB de Horn:

$

  P(F(x)) &=> P(x) \

  Q(x) &=> P(F(x)) \

  P(A) \

  Q(B)

$

Seja FC um algoritmo "Forward Chaining" com Busca em Largura que, repetidamente, adiciona à KB todos os consequentes das regras satisfeitas a cada passo; seja BC um algoritmo "Backward Chaining" com Busca em Profundidade da esquerda para a direita, que testa cláusulas na ordem em que elas aparecem na KB. Quais afirmações são verdadeiras? Justifique.

- *a.* FC vai inferir o literal $Q(A)$.

- *b.* FC vai inferir o literal $P(B)$.

- *c.* Se FC falhar na obtenção de um dado literal, então esse literal não é consequência lógica da KB.

- *d.* BC vai retornar "true" dada a pergunta $P(B)$.

- *e.* Se BC não retornar "true" dado um literal como pergunta, então esse literal não é consequência lógica da KB.



*Resolução*:

- *a) Falso*: Para o FC inferir um literal, ele precisa aparecer no consequente de alguma regra. O predicado $Q$ não aparece no consequente de nenhuma regra, logo FC nunca adicionará um novo fato do tipo $Q(dots)$.

- *b) Verdadeiro*: Com a substituição $theta = {x \/ B}$, a partir de $Q(B)$ a 2ª regra infere $P(F(B))$; em seguida, a 1ª regra infere $P(B)$.

- *c) Verdadeiro*: O FC com busca em largura é completo para cláusulas de Horn — se um literal é consequência lógica da KB, FC eventualmente o encontrará; se o algoritmo terminar (falhar) sem obtê-lo, ele não é consequência lógica _(com a observação de que, em domínios infinitos com símbolos de função, FC é semidecidível: se o literal for falso, pode entrar em loop sem terminar)_.

- *d) Falso*: Para o objetivo $P(B)$, o BC testa a 1ª regra ($P(F(x)) => P(x)$) na ordem da KB, unificando $x = B$ e gerando o novo subobjetivo $P(F(B))$; em seguida aplica novamente a 1ª regra gerando $P(F(F(B)))$, $P(F(F(F(B))))$, etc., entrando em *laço infinito* sem nunca chegar à 2ª regra.

- *e) Falso*: Como visto nos itens (b) e (d), $P(B)$ é consequência lógica da KB, mas o BC não retorna "true" por entrar em laço infinito.



== Questão 6 — Acarretamento e Solucionador SAT

*Enunciado*: Considere as sentenças $S_1: (X_1 and X_2) -> Y$ e $S_2: (not X_1 or X_2) -> Y$.

- *a)* Suponha que tenhamos a hipótese $H: Y <-> (X_1 or X_2)$. Diga, justificando, se cada afirmativa é verdadeira ou falsa: (i) $H models S_1$; (ii) $H models S_2$.

- *b)* Imagine um solucionador mágico $"SAT"(S)$ que retorna verdadeiro se $S$ for satisfatível e falso caso contrário. Qual(is) expressão(ões) retorna(m) verdadeiro se, e somente se, $H' models S_1$ e $H' models S_2$?

  - I. $"SAT"(H' and not(S_1 and S_2))$

  - II. $not "SAT"(H' and not(S_1 and S_2))$

  - III. $"SAT"(not H' or (S_1 and S_2))$

  - IV. $not "SAT"(not H' or (S_1 and S_2))$



*Resolução*:

- *a.i) Verdadeira*: Para $S_1$ ser falso, precisamos de $X_1 = V$, $X_2 = V$ e $Y = F$. Porém, nesse caso $X_1 or X_2 = V$, o que torna $H: F <-> V$ falso. Logo, não existe modelo em que $H$ é verdadeiro e $S_1$ é falso.

- *a.ii) Falsa*: Contraexemplo: $X_1 = F, X_2 = F, Y = F$. Nesse modelo, $H$ é $F <-> F$ (verdadeiro), mas $S_2$ é $(V or F) -> F$ (falso). Portanto, $H tack.r.not S_2$.

- *b) Apenas II — $not "SAT"(H' and not(S_1 and S_2))$*: Sabemos que $A models B <==> (A and not B)$ é insatisfatível.

  - I retorna verdadeiro exatamente quando existe contraexemplo ($H'$ verdadeiro e $S_1 and S_2$ falso), ou seja, o oposto do desejado.

  - II retorna verdadeiro se, e somente se, $H' and not(S_1 and S_2)$ é insatisfatível — exatamente $H' models (S_1 and S_2)$.

  - III e IV testam se $H' -> (S_1 and S_2)$ é satisfatível (e não válida); qualquer modelo com $H' = F$ já satisfaz $not H' or (S_1 and S_2)$, independentemente de $H' models (S_1 and S_2)$.



== Questão 7 — Conversão para FNC e Prova por Resolução

*Enunciado*:

- *a)* (Valor: 0,5) Converta as sentenças da KB a seguir para a Forma Normal Conjuntiva (FNC):

  - $S_1: A <=> (B or E)$

  - $S_2: E => D$

  - $S_3: C and F => not B$

  - $S_4: E => B$

  - $S_5: B => F$

  - $S_6: B => C$

- *b)* (Valor: 0,5) Use Resolução para provar que $"KB" models not A and not B$.



*Resolução*:



*a) Conversão para FNC*:

- $S_1$: $(A => (B or E)) and ((B or E) => A) equiv (not A or B or E) and ((not B and not E) or A) equiv (not A or B or E) and (not B or A) and (not E or A)$

  - Cláusula 1.1: $not A or B or E$

  - Cláusula 1.2: $not B or A$

  - Cláusula 1.3: $not E or A$

- $S_2$: $not E or D$

- $S_3$: $not(C and F) or not B equiv not C or not F or not B$

- $S_4$: $not E or B$

- $S_5$: $not B or F$

- $S_6$: $not B or C$



*b) Prova por Resolução* (negando $not A and not B$, obtemos por De Morgan a cláusula $A or B$):

7. $A or B$ _(negação da conclusão)_

8. $A$ _(resolução de 7 e 1.2)_

9. $B or E$ _(resolução de 8 e 1.1)_

10. $B$ _(resolução de 9 e 4)_

11. $F$ _(resolução de 10 e 5)_

12. $not C$ _(resolução de 3, 10 e 11)_

13. $C$ _(resolução de 10 e 6)_

14. $square$ _(resolução de 12 e 13: $C and not C$ — cláusula vazia)_



Logo, $"KB" models not A and not B$.



== Questão 8 — Tradução para LPO (Reunião Familiar)

*Enunciado*: Três pessoas, Alex, Bety e Carol estão indo para uma reunião familiar. Predicados: $"Trouxe"(p, i)$, $"Cozinhou"(p, d)$, $"Jogou"(p, g)$.

- *a)* (Valor: 0,5) Selecione quais sentenças são traduções sintaticamente corretas para: _"Pelo menos um prato cozinhado por Alex foi trazido por Bety."_

  - $exists d \, "Cozinhou"(A, d) and "Trouxe"(B, d)$

  - $[exists d \, "Cozinhou"(A, d)] and [forall d' and (d' = d) \, "Trouxe"(B, d')]$

  - $not [forall d \, "Cozinhou"(A, d) or "Trouxe"(B, d)]$

  - $exists d_1, d_2 \, "Cozinhou"(A, d_1) and (d_2 = d_1) and "Trouxe"(B, d_2)$

- *b)* (Valor: 0,5) Traduza: _"Pelo menos um jogo jogado por Carol foi jogado apenas por pessoas que trouxeram pratos."_



*Resolução*:

- *a)* São corretas a *1ª* ($exists d \, "Cozinhou"(A, d) and "Trouxe"(B, d)$) e a *4ª* ($exists d_1, d_2 \, "Cozinhou"(A, d_1) and (d_2 = d_1) and "Trouxe"(B, d_2)$). _(A 2ª tem a variável $d$ fora do escopo do quantificador e erro sintático; a 3ª equivale a $exists d \, (not "Cozinhou"(A, d) and not "Trouxe"(B, d))$.)_

- *b)* $exists g \, ("Jogou"("Carol", g) and forall p \, ("Jogou"(p, g) => exists d \, "Trouxe"(p, d)))$



== Questão 9 — Inferência em LPO: "Cavalos são Animais"

*Enunciado*: De _"Cavalos são animais"_, segue-se que _"A cabeça de um cavalo é a cabeça de um animal"_. Use os predicados $"CabeçaDe"(h, x)$, $"Cavalo"(x)$ e $"Animal"(x)$:

- *a.* (Valor: 0,5) Traduza a premissa e a conclusão para LPO.

- *b.* (Valor: 0,5) Negue a conclusão e converta a premissa e a conclusão negada para FNC (use skolemização).

- *c.* (Valor: 0,5) Use a resolução para mostrar que a conclusão decorre da premissa.



*Resolução*:



*a) Tradução*:

- *Premissa*: $forall x \, ("Cavalo"(x) => "Animal"(x))$

- *Conclusão*: $forall h \, forall x \, (("CabeçaDe"(h, x) and "Cavalo"(x)) => exists a \, ("Animal"(a) and "CabeçaDe"(h, a)))$



*b) Negação da conclusão, Skolemização e FNC*:

$

  &not (forall h \, forall x \, (not("CabeçaDe"(h, x) and "Cavalo"(x)) or exists a \, ("Animal"(a) and "CabeçaDe"(h, a)))) \

  equiv &exists h \, exists x \, ("CabeçaDe"(h, x) and "Cavalo"(x) and forall a \, (not "Animal"(a) or not "CabeçaDe"(h, a)))

$

Como $exists h$ e $exists x$ não dependem de nenhum quantificador universal anterior, substituímos $h$ e $x$ pelas constantes de Skolem $H$ e $X$, e eliminamos $forall a$. Convertendo também a premissa para FNC, obtemos as cláusulas:

1. $"CabeçaDe"(H, X)$

2. $"Cavalo"(X)$

3. $not "Animal"(a) or not "CabeçaDe"(H, a)$

4. $not "Cavalo"(x) or "Animal"(x)$ _(premissa)_



*c) Resolução*:

5. $"Animal"(X)$ _(resolução de 4 e 2, com ${x \/ X}$)_

6. $not "CabeçaDe"(H, X)$ _(resolução de 5 e 3, com ${a \/ X}$)_

7. $square$ _(resolução de 6 e 1 — cláusula vazia)_



Logo, a negação da conclusão é insatisfatível e a conclusão decorre da premissa.



== Questão 10 — Solucionador VAL, Contagem de Modelos e Resolução

*Enunciado*:

- *a)* (Valor: 0,5) Com um solucionador $"VAL"(S)$ (retorna verdadeiro se $S$ for válida), qual(is) expressão(ões) retorna(m) verdadeiro se, e somente se, $H models S_1$ e $H models S_2$?

  - i. $"VAL"(not H or (S_1 and S_2))$

  - ii. $not "VAL"(H and not(S_1 and S_2))$

  - iii. $"VAL"(H and not(S_1 and S_2))$

  - iv. $not "VAL"(not H or (S_1 and S_2))$

- *b)* (Valor: 0,5) Dada $S_3 = (A or B or not C) and (A or not B or D) and (not B or not D)$, em quantos modelos $S_3$ é verdadeira?

- *c)* (Valor: 0,5) Diga, justificando, se $S_3 models (A and B and not D)$.

- *d)* (Valor: 0,5) Prove, usando Resolução, que $S_3 models (C => (A or B or D))$.



*Resolução*:

- *a) Apenas i — $"VAL"(not H or (S_1 and S_2))$*: Pois $H models (S_1 and S_2) <==> H => (S_1 and S_2)$ é válida $<==> not H or (S_1 and S_2)$ é válida. _(No item ii, insatisfatível é diferente de não-válido.)_

- *b) 8 modelos*:

  - Se $B = F$: a 2ª e a 3ª cláusulas são sempre verdadeiras; resta a 1ª cláusula $(A or not C)$. Para as 3 variáveis livres $(A, C, D)$ há $2^3 = 8$ combinações; excluindo o caso falso ($A = F, C = V$, com $D in {V, F}$ — 2 combinações), restam *6 modelos*.

  - Se $B = V$: a 3ª cláusula ($not B or not D$) obriga $D = F$; a 1ª cláusula é verdadeira; a 2ª cláusula reduz-se a $A$, obrigando $A = V$; $C$ fica livre (*2 modelos*).

  - Total: $6 + 2 = 8$ modelos.

- *c) Falso ($S_3 tack.r.not (A and B and not D)$)*: Com $A = B = C = D = F$, temos $S_3 = V$, mas $A and B and not D = F$.

- *d) Prova por Resolução*:

  Cláusulas de $S_3$: (1) $A or B or not C$, (2) $A or not B or D$, (3) $not B or not D$.

  Negando a conclusão $C => (A or B or D) equiv not C or A or B or D$, obtemos $C and not A and not B and not D$:

  4. $C$

  5. $not A$

  6. $not B$

  7. $not D$

  8. $B or not C$ _(resolução de 5 e 1)_

  9. $B$ _(resolução de 8 e 4)_

  10. $square$ _(resolução de 9 e 6: $B and not B$ — cláusula vazia)_



  Logo, $S_3 models (C => (A or B or D))$.



== Questão 11 — Representação Lógica e Cláusulas de Horn

*Enunciado*: _"Uma pessoa que é radical ($R$) é elegível ($E$) se for conservadora ($C$), mas de outra forma não é elegível."_

- *a)* (Valor: 0,5) Quais sentenças representam corretamente esta afirmação? (i) $(R and E) <=> C$; (ii) $R => (E <=> C)$; (iii) $R => ((C => E) or not E)$.

- *b)* (Valor: 0,5) O que são cláusulas de Horn?

- *c)* (Valor: 0,5) Quais sentenças do item (a) podem ser expressas como conjunções de cláusulas de Horn?



*Resolução*:

- *a) Apenas (ii) — $R => (E <=> C)$*: Dado que a pessoa é radical ($R$), ela é elegível ($E$) se, e somente se, for conservadora ($C$). _(A sentença i afirma incorretamente que ser conservadora implica ser radical e elegível; a sentença iii equivale a $not R or not C or E or not E$, que é uma tautologia.)_

- *b)* *Cláusulas de Horn* são cláusulas (disjunções de literais) com *no máximo um literal positivo*.

- *c)* *Todas as três (i, ii e iii)* podem ser expressas como conjunções de cláusulas de Horn:

  - *i)* $(not R or not E or C) and (not C or R) and (not C or E)$ — cada cláusula tem exatamente 1 literal positivo.

  - *ii)* $(not R or not E or C) and (not R or not C or E)$ — cada cláusula tem exatamente 1 literal positivo.

  - *iii)* $not R or not C or E or not E$ — possui apenas 1 literal positivo.



== Questão 12 — Substituição, Verificação de Ocorrência e Skolemização

*Enunciado*:

- *a)* (Valor: 0,5) Dada a premissa $forall x \, exists y \, P(x, y)$, não é válido concluir $exists q \, P(q, q)$. Dê um exemplo de predicado $P$ onde a premissa é verdadeira, mas a conclusão é falsa.

- *b)* (Valor: 0,5) Mostre que um mecanismo de inferência sem verificação de ocorrência (permitindo unificar $P(x, F(x))$ com $P(q, q)$) permite inferir incorretamente $exists q \, P(q, q)$ de $forall x \, exists y \, P(x, y)$.

- *c)* (Valor: 0,5) Mostre que uma Skolemização incorreta de $forall x \, exists y \, P(x, y)$ para $P(x, "Sk"_0)$ (constante em vez de função de $x$) também permite inferir $exists q \, P(q, q)$.



*Resolução*:

- *a)* No domínio dos números naturais, seja $P(x, y): x < y$. A premissa $forall x \, exists y \, (x < y)$ é verdadeira, mas a conclusão $exists q \, (q < q)$ é falsa.

- *b)* Skolemizando corretamente a premissa e eliminando $forall x$, temos (1) $P(x, F(x))$. Negando a conclusão $exists q \, P(q, q)$, obtemos (2) $not P(q, q)$. Sem *occurs check*, o algoritmo unifica $P(x, F(x))$ com $P(q, q)$ (via ${x \/ q, q \/ F(x)}$), derivando a cláusula vazia $square$ e concluindo incorretamente $exists q \, P(q, q)$.

- *c)* Com a Skolemização incorreta temos (1) $P(x, "Sk"_0)$, e negando a conclusão temos (2) $not P(q, q)$. Unificando com ${x \/ "Sk"_0, q \/ "Sk"_0}$, obtemos $P("Sk"_0, "Sk"_0)$ e $not P("Sk"_0, "Sk"_0)$, derivando a cláusula vazia $square$ e concluindo incorretamente $exists q \, P(q, q)$.



== Questão 13 — Prova por Regras de Inferência (Lógica Proposicional)

*Enunciado*: (Valor: 0,5) Considere a KB: (1) $P$, (2) $not Q$, (3) $P -> R$, (4) $not Q or W$, (5) $W -> P$, (6) $not R or W$. Mostre que $W$ é consequência lógica da KB usando regras de inferência.



*Resolução*:

7. $R$ _(de 1 e 3, por Modus Ponens)_

8. $R -> W$ _(equivalência lógica da linha 6)_

9. $W$ _(de 7 e 8, por Modus Ponens — ou diretamente de 6 e 7 por silogismo disjuntivo)_



== Questão 14 — Classificação de Fórmula Proposicional

*Enunciado*: (Valor: 0,5) A fórmula $(P -> Q) <-> (P or not Q)$ é válida, satisfatível ou insatisfatível? Justifique.



*Resolução*:

#align(center)[

  #table(

    columns: 5,

    align: center,

    [$P$], [$Q$], [$P -> Q$], [$P or not Q$], [$(P -> Q) <-> (P or not Q)$],

    [V], [V], [V], [V], [V],

    [V], [F], [F], [V], [F],

    [F], [V], [V], [F], [F],

    [F], [F], [V], [V], [V],

  )

]

A fórmula é *satisfatível (mas não válida)*: não é válida pois para $P = V, Q = F$ resulta em falso; não é insatisfatível pois para $P = F, Q = F$ (ou $P = V, Q = V$) resulta em verdadeiro.



== Questão 15 — Tradução para LPO com Vocabulário Dado

*Enunciado*: Usando apenas os predicados $"irmã"(X, Y)$, $"casada_com"(X, Y)$, $"trabalha_em"(X, Y)$, $"pessoa"(X)$, $"empresa"(X)$, $"conhece"(X, Y)$, $"possui"(X, Y)$, $"objeto"(X)$, $"cor"(X)$ e $"cor"(X, Y)$:

- *a)* (Valor: 0,5) _"A irmã de Pedro é casada com alguém que trabalha na FGV."_

- *b)* (Valor: 0,5) _"Lucas é uma pessoa que conhece alguém que possui uma bicicleta azul."_



*Resolução*:

- *a)* $exists a \, exists m \, ("pessoa"(a) and "irmã"(a, "Pedro") and "pessoa"(m) and "casada_com"(a, m) and "trabalha_em"(m, "FGV"))$

- *b)* $"pessoa"("Lucas") and exists a \, exists b \, ("pessoa"(a) and "conhece"("Lucas", a) and "possui"(a, b) and "objeto"(b) and "cor"("Azul", b))$ _(onde a bicicleta é representada pelo objeto $b$ e $"Lucas", "Azul"$ são constantes)_.



== Questão 16 — Regras de Inferência em LPO

*Enunciado*: (Valor: 0,5) Considere a KB: (1) $P(1)$, (2) $Q(1) or Q(2)$, (3) $forall c \, P(c) -> not Q(c)$, (4) $forall d, e \, P(d) and Q(e) -> A(e) or A(d)$, (5) $forall f, g \, P(f) and Q(g) -> R(g, f)$, (6) $forall h, i \, R(h, i) -> A(h)$. Mostre que $exists a \, A(a)$ é consequência lógica da KB.



*Resolução*:

7. $not Q(1)$ _(de 1 e 3, com $theta = {c \/ 1}$, Modus Ponens)_

8. $Q(2)$ _(de 7 e 2, Silogismo Disjuntivo)_

9. $R(2, 1)$ _(de 1, 8 e 5, com $theta = {f \/ 1, g \/ 2}$, Modus Ponens)_

10. $A(2)$ _(de 9 e 6, com $theta = {h \/ 2, i \/ 1}$, Modus Ponens)_

11. $exists a \, A(a)$ _(de 10, Introdução Existencial)_



== Questão 17 — Cláusulas e Cláusulas Definidas

*Enunciado*: (Valor: 0,5) a) O que são cláusulas? b) E o que são cláusulas definidas?



*Resolução*:

- *a)* *Cláusulas* são disjunções de literais.

- *b)* *Cláusulas definidas* são cláusulas com *exatamente 1 literal positivo*.



== Questão 18 — Resolução em LPO (Laura)

*Enunciado*: (Valor: 0,5) Dada a KB: (1) $R(x) or not Q(x)$, (2) $P(y) or not R(y) or not W(y)$, (3) $W(z)$, (4) $Q("Laura")$, prove por Resolução que $"KB" models P("Laura")$.



*Resolução*:

5. $not P("Laura")$ _(negação da conclusão)_

6. $not R("Laura") or not W("Laura")$ _(resolução de 5 e 2, $theta = {y \/ "Laura"}$)_

7. $not R("Laura")$ _(resolução de 6 e 3, $theta = {z \/ "Laura"}$)_

8. $not Q("Laura")$ _(resolução de 7 e 1, $theta = {x \/ "Laura"}$)_

9. $square$ _(resolução de 8 e 4 — cláusula vazia)_



== Questão 19 — Conversão para FNC em LPO (Passo a Passo)

*Enunciado*: (Valor: 0,5) Escreva a sentença $forall x \, [forall y \, A(y) -> L(x, y)] -> [exists z \, L(z, x)]$ na Forma Normal Conjuntiva, mostrando o passo a passo.



*Resolução*:

1. *Retirada do $->$ externo*:

   $

     forall x \, (not [forall y \, (A(y) -> L(x, y))] or [exists z \, L(z, x)])

   $

2. *Retirada do $->$ interno*:

   $

     forall x \, (not [forall y \, (not A(y) or L(x, y))] or [exists z \, L(z, x)])

   $

3. *Colocando a negação para dentro*:

   $

     forall x \, ([exists y \, not(not A(y) or L(x, y))] or [exists z \, L(z, x)])

   $

4. *Dupla negação e De Morgan*:

   $

     forall x \, ([exists y \, (A(y) and not L(x, y))] or [exists z \, L(z, x)])

   $

5. *Skolemização* ($y$ substituído por $F(x)$ e $z$ por $G(x)$):

   $

     forall x \, ([A(F(x)) and not L(x, F(x))] or L(G(x), x))

   $

6. *Retirada do quantificador universal $forall x$*:

   $

     [A(F(x)) and not L(x, F(x))] or L(G(x), x)

   $

7. *Distributividade de $or$ sobre $and$*:

   $

     (A(F(x)) or L(G(x), x)) and (not L(x, F(x)) or L(G(x), x))

   $

