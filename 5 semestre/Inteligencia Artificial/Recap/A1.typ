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

    Notas de Aula e Listas de Exercícios — Revisão para A1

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

  *Nota*: Este resumo reúne as notas de aula e resoluções de listas de exercícios feitas pelo veterano Jaime Willian Carneiro da Silva ao cursar a disciplina de *Inteligência Artificial* (Assunto da A1: Capítulos 2, 3, 7, 8 e 9 do livro-texto), abrangendo Lógica Proposicional, Cálculo de Predicados (Lógica de 1ª Ordem), Inferência por Resolução e Algoritmos de Busca.

]



// ============================ PÁGINAS POSTERIORES =========================

#outline(title: "Conteúdo")



#pagebreak()



#align(center + horizon)[

  = Lógica Proposicional (Capítulo 7)

]



#pagebreak()



== Sintaxe, Semântica e Consequência Lógica

_Aula de 16 de março de 2026._



Um agente baseado em conhecimento mantém uma *Base de Conhecimento* ($"KB"$, do inglês _Knowledge Base_), composta por *sentenças* escritas conforme uma *sintaxe* bem definida. Por exemplo, na aritmética:

$

  alpha: x + y = 4, wide 7 = 4 times y

$



Diferentes atribuições de valores definem *modelos* distintos — por exemplo, $m_1: (x = 3, y = 4)$ e $m_2: (x = 1, y = 3)$. Quando uma sentença $alpha$ é verdadeira sob um modelo $m$, dizemos que *"$m$ satisfaz a sentença $alpha$"* ou que *"$m$ é modelo da sentença $alpha$"*.



#definition([Semântica e Conjunto de Modelos])[

  A *semântica* é a atribuição de um valor-verdade para uma sentença em um determinado modelo. Denotamos por $M(alpha)$ o conjunto de todos os modelos que satisfazem a sentença $alpha$ (isto é, que tornam $alpha$ verdadeira).

]



#definition([Consequência Lógica (Acarretamento)])[

  Dizemos que $alpha$ *acarreta* $beta$ (ou que $beta$ é *consequência lógica* de $alpha$), denotado por $alpha models beta$, quando em todos os modelos em que $alpha$ é verdadeira, $beta$ também é verdadeira:

  $

    alpha models beta <==> M(alpha) subset.eq M(beta)

  $

]



== Exemplo: O Mundo de Wumpus

Considere um ambiente em grade $4 times 4$, no qual o agente começa na posição $[1, 1]$, pode voltar para quadrados anteriores e marca as posições já visitadas com `V`. A notação utilizada é:

- *A*: Agente

- *B*: Brisa (indica poço adjacente)

- *R*: Brilho / Ouro

- *OK*: Quadrado seguro

- *P*: Poço

- *F* (ou *S*): Fedor (indica Wumpus adjacente)

- *V*: Visitado

- *W*: Wumpus



A sequência de inferências a partir da base de conhecimento ocorre da seguinte forma:

1. *Posição inicial $[1, 1]$*: Não há brisa nem fedor. Logo, $[1, 1]$, $[1, 2]$ e $[2, 1]$ são marcados como `OK`.

2. *Movimento para $[2, 1]$*: O agente marca $[1, 1]$ como `V` e percebe uma *brisa* (`B`) em $[2, 1]$. Como sentiu brisa em $[2, 1]$, conclui que há um poço (`P?`) em $[2, 2]$ ou em $[3, 1]$.

3. *Retorno e movimento para $[1, 2]$*: A posição segura disponível é $[1, 2]$. Ao visitá-la, o agente percebe *fedor* (`S`), mas *não* percebe brisa.

   - Como há fedor em $[1, 2]$, o Wumpus deve estar em $[1, 3]$, $[2, 2]$ ou $[1, 1]$.

   - $[1, 1]$ já era sabido como `OK`.

   - $[2, 2]$ não pode conter o Wumpus, pois não havia fedor em $[2, 1]$.

   - Portanto, o Wumpus está em $[1, 3]$.

   - Além disso, como não há brisa em $[1, 2]$, $[2, 2]$ também não contém poço (`OK`), o que permite concluir que o poço está em $[3, 1]$.



=== Verificação de Modelos e Mecanismos de Inferência

Na Figura 7.5 do livro-texto, consideram-se os modelos possíveis para a presença de poços nos quadrados $[1, 2]$, $[2, 2]$ e $[3, 1]$, dados os fatos da base de conhecimento $"BC"$ (nada em $[1, 1]$ e brisa em $[2, 1]$). Sejam as sentenças:

- $alpha_1$: "não há poço em $[1, 2]$";

- $alpha_2$: "não há poço em $[2, 2]$".



Verificando os modelos que satisfazem $"KB"$:

- $"KB" models alpha_1$? *Sim* $==>$ $"KB" tack.r_i alpha_1$.

- $"KB" models alpha_2$? *Não* $==>$ $"KB" tack.r.not_i alpha_2$.



O mecanismo de inferência usado nesse exemplo é a *verificação de modelos*. A notação $"KB" tack.r_i alpha_1$ significa que o mecanismo de inferência $i$ gera $alpha_1$ a partir de $"KB"$.



#block(

  width: 100%,

  fill: rgb("#c5f7fd"),

  inset: 1em,

  stroke: 1.5pt + rgb("#066875"),

  radius: 5pt

)[

  *Propriedades de um mecanismo de inferência $i$*:

  1. Um mecanismo de inferência $i$ é *correto* (ou *consistente*) quando gera apenas consequências lógicas de $"KB"$.

  2. Um mecanismo de inferência $i$ é *completo* quando é capaz de gerar *todas* as consequências lógicas de $"KB"$.

]



No *Cálculo Proposicional*, trabalhamos com símbolos proposicionais $P, Q, R, dots$



== Regras de Inferência Clássicas e Prova por Contradição

_Aula de 23 de março de 2026._



Lembrando as regras básicas:

- *Equivalência lógica*: $A equiv B <==> (A models B) and (B models A)$, donde $frac(A equiv B, A models B)$.

- *Modus Ponens (MP)*: $frac(P -> Q \, P, Q)$.

- *Modus Tollens (MT)*: $frac(P -> Q \, not Q, not P)$.



#example([Exercício 3 — Lista 2 (O Unicórnio)])[

  _Enunciado_: "Se o unicórnio é mítico, então é imortal, mas se não é mítico, então é um mamífero mortal. Se o unicórnio é imortal ou um mamífero mortal, então tem chifre. O unicórnio é mágico se tiver chifre." Usando regras de inferência clássicas (sem resolução), prove se o unicórnio tem chifre (usando prova por contradição).



  *Definição dos símbolos* (note que "mas" é sinônimo de "e"):

  - $P$: o unicórnio é mítico ($not P$: não é mítico)

  - $Q$: é imortal

  - $R$: é um mamífero mortal

  - $C$: tem chifre

  - $D$: é mágico



  *Base de Conhecimento ($"KB"$)*:

  1. $P -> Q$

  2. $not P -> R$

  3. $(Q or R) -> C$

  4. $C -> D$



  *Objetivo*: Provar $"KB" models C$. Na prova por contradição, acrescenta-se à $"KB"$ que a consequência desejada é falsa ($not C$):

  5. $not C$ _(hipótese da prova por contradição)_

  6. $not (Q or R)$ _(de 3 e 5, por MT)_

  7. $not Q and not R$ _(de 6, por Lei de De Morgan)_

  8. $not Q$ _(de 7, por eliminação do $and$)_

  9. $not R$ _(de 7, por eliminação do $and$)_

  10. $P$ _(de 2 e 9, por MT)_

  11. $not P$ _(de 1 e 8, por MT)_

  12. $(P and not P) equiv "Falso"$ _(de 10 e 11, por introdução do $and$)_



  Logo, por contradição, concluímos que $"KB" models C$ (e, por Modus Ponens com 4, também $"KB" models D$).

]



== Prova por Resolução e Forma Normal Conjuntiva (FNC)

A regra de *eliminação do "$or$"* (resolução unitária) estabelece:

$

  frac(P or Q \, not P, Q)

$



De forma geral, a regra de *resolução* para uma cláusula e um literal complementar é ($1 <= i <= k$):

$

  frac(P_1 or P_2 or dots or P_k \, not P_i, P_1 or P_2 or dots or P_(i-1) or P_(i+1) or dots or P_k)

$

onde o resultado obtido chama-se *resolvente*.



Generalizando para duas cláusulas quaisquer:

$

  frac(P_1 or P_2 or dots or P_k \, not P_1 or l_2 or dots or l_m, P_2 or dots or P_k or l_2 or dots or l_m)

$

_(Não é necessário manter parênteses entre as partes do resolvente.)_



#block(

  width: 100%,

  fill: rgb("#c5f7fd"),

  inset: 1em,

  stroke: 1.5pt + rgb("#066875"),

  radius: 5pt

)[

  *Observações fundamentais sobre Resolução*:

  1. *Apenas um par de literais opostos por vez*: Só se pode resolver um único par de literais complementares em cada passo.

     - _Errado_: $frac(P or not Q or R \, not P or Q, R)$

     - _Correto_: $frac(P or not Q or R \, not P or Q, not Q or R or Q)$

  2. *Fatoração*: No resolvente, mantém-se apenas uma cópia de cada literal repetido.

     - _Exemplo_: $frac(P or Q \, P or not Q or R, P or P or R equiv P or R)$

]



#definition([Cláusula, Cláusula Definida e Cláusula de Horn])[

  - *Cláusula*: disjunção de literais.

  - *Cláusula definida*: cláusula com *exatamente 1* literal positivo. Como $P -> Q equiv not P or Q$, temos por exemplo:

    $

      not P_1 or not P_2 or not P_3 or P_4 equiv not(P_1 and P_2 and P_3) or P_4 equiv (P_1 and P_2 and P_3) -> P_4

    $

  - *Cláusula de Horn*: cláusula com *no máximo 1* literal positivo.

]



=== Gramática da Forma Normal Conjuntiva (FNC / CNF)

$

  "Sentença FNC" &-> "Cláusula"_1 and dots and "Cláusula"_n \

  "Cláusula" &-> "Literal"_1 or dots or "Literal"_m \

  "Literal" &-> "Símbolo" mid(|) not "Símbolo" \

  "Símbolo" &-> P mid(|) Q mid(|) R mid(|) dots \

  "FormaCláusulaHorn" &-> "FormaCláusulaDefinida" mid(|) "FormaCláusulaObjetivo" \

  "FormaCláusulaDefinida" &-> ("Símbolo"_1 and dots and "Símbolo"_n) => "Símbolo" \

  "FormaCláusulaObjetivo" &-> ("Símbolo"_1 and dots and "Símbolo"_n) => "Falso"

$



#pagebreak()



#align(center + horizon)[

  = Cálculo de Predicados e Inferência em 1ª Ordem (Capítulos 8 e 9)

]



#pagebreak()



== Sintaxe e Elementos da Lógica de 1ª Ordem

_Aula de 30 de março de 2026._



No cálculo proposicional não existem variáveis, o que impede expressar generalizações de forma estruturada. Por exemplo, o silogismo:

- $P$: Todo homem é mortal

- $Q$: Sócrates é homem

- $R$: Sócrates é mortal



não pode ser deduzido apenas pela estrutura proposicional de $P, Q, R$. No *Cálculo de Predicados (CP)* (Lógica de 1ª Ordem), escrevemos:

$

  frac(forall x \, "Homem"(x) -> "Mortal"(x) \, "Homem"("Sócrates"), "Mortal"("Sócrates"))

$



O Cálculo de Predicados modela o mundo por meio de:

- *Objetos* (referenciados por constantes);

- *Relações entre objetos* (predicados unários, binários, etc.);

- *Funções*.



*Convenções de escrita e definições*:

- *Variáveis* começam com letra minúscula (ex.: $x, y$).

- *Constantes* e *predicados* começam com letra maiúscula.

- *Aridade*: número de argumentos de uma relação ou função.

  - $"Irmão"(x, y)$: predicado *binário* (aridade 2).

  - $"Pessoa"("Richard")$: predicado *unário* (aridade 1).

  - $"Perna_esquerda"("Richard") = "Canhotinha"$: função cujo retorno é a constante $"Canhotinha"$, que se refere ao objeto.



#block(

  width: 100%,

  fill: rgb("#c5f7fd"),

  inset: 1em,

  stroke: 1.5pt + rgb("#066875"),

  radius: 5pt

)[

  *Escopo de quantificadores e implicação*:

  - Em $forall x dots$, o *escopo* (alcance) do quantificador é tudo o que vem depois (costuma-se usar parênteses para deixar o escopo explícito).

  - Toda variável presente em uma sentença deve estar dentro do escopo de algum quantificador; caso contrário, há um *erro sintático*.

  - Na implicação $A -> B$, sempre que o antecedente $A$ for *Falso*, a implicação inteira é *Verdadeira*.

]



== Tradução para Lógica de 1ª Ordem e Regras de Inferência

_Aula de 1 de abril de 2026._



- *Constantes*: nomes que se referem a objetos.

- *Termos*: constantes, variáveis ou saídas de funções.

- *Negação de quantificadores*:

  $

    not forall x \, P(x) &equiv exists x \, not P(x) \

    not exists x \, P(x) &equiv forall x \, not P(x)

  $



#example([Exercício 2 — Tradução para Lógica de 1ª Ordem])[

  - *a)* $"Ocupação"("Emília", "Cirurgiã") or "Ocupação"("Emília", "Advogada")$

  - *b)* $"Ocupação"("Joe", "Ator") and ("Ocupação"("Joe", "Cirurgião") or "Ocupação"("Joe", "Advogado") or "Ocupação"("Joe", "Médico"))$

    - _Alternativa_: $"Ocupação"("Joe", "Ator") and exists o \, (not(o = "Ator") and "Ocupação"("Joe", o))$

  - *c)* $forall p \, "Ocupação"(p, "Cirurgião") => "Ocupação"(p, "Médico")$

  - *d)* $not exists p_2 \, ("Cliente"("Joe", p_2) and "Ocupação"(p_2, "Advogado"))$

  - *e)* $exists p_1 \, ("Chefe"(p_1, "Emília") and "Ocupação"(p_1, "Médico"))$

  - *f)* $exists p_1 \, ("Ocupação"(p_1, "Médico") and (forall p_2 \, "Cliente"(p_2, p_1) -> "Ocupação"(p_2, "Advogado")))$

  - *g)* $forall p_1 \, ("Ocupação"(p_1, "Cirurgião") -> (exists p_2 \, "Ocupação"(p_2, "Advogado") and "Cliente"(p_1, p_2)))$

]



=== Instanciação e Modus Ponens Generalizado

- *Instanciação Universal*:

  $

    frac(forall v \, alpha, "Subst"({v \/ g}, alpha))

  $

- *Instanciação Existencial*:

  $

    frac(exists v \, alpha, "Subst"({v \/ k}, alpha))

  $

  onde $k$ é um nome de constante que *não ocorre* na $"KB"$ (constante de Skolem).



#definition([Modus Ponens Generalizado])[

  Para sentenças atômicas $p_i, p'_i, q$ e uma substituição $theta$ tal que $"SUBST"(theta, p'_i) = "SUBST"(theta, p_i)$ para todo $i$:

  $

    frac(p'_1 \, p'_2 \, dots \, p'_n \, (p_1 and p_2 and dots and p_n => q), "SUBST"(theta, q))

  $

]



== Unificação e Resolução em 1ª Ordem (Capítulo 9)

_Aula de 6 de abril de 2026._



Intuitivamente, o Modus Ponens combina uma implicação com fatos que satisfazem os seus requisitos. Para casar sentenças com variáveis, utilizamos a *unificação*:

$

  "Unificar"(p, q) = theta wide "tal que" wide "Subst"(theta, p) = "Subst"(theta, q)

$

A notação de substituição ${v \/ A}$ indica substituir a variável $v$ por $A$.



- *Padronização de variáveis*: Considere as sentenças separadas $"Conhece"("João", x)$ e $"Conhece"(x, "Elisabeth")$. Sem renomear, a unificação falha pois a mesma variável $x$ precisaria assumir dois valores diferentes. *Padronizar variáveis* consiste em usar nomes diferentes para variáveis de sentenças distintas.

- *Verificação de ocorrência (occurs check)*: Uma variável não pode unificar com um termo complexo que contenha essa própria variável. Por exemplo, $x$ e $F(x)$ *não são unificáveis*, pois $x in F(x)$.



=== Conversão para FNC em 1ª Ordem

Considere a sentença _"Todo mundo que ama todos os animais é amado por alguém"_:

$

  forall x \, [forall y \, "Animal"(y) => "Ama"(x, y)] => [exists y \, "Ama"(y, x)]

$

_(Atenção: não confundir a variável $y$ do primeiro quantificador com a variável $y$ do segundo.)_



*Etapas para conversão em FNC*:

1. Eliminar implicações;

2. Mover negações ($not$) para dentro;

3. Padronizar variáveis;

4. *Skolemizar* (remover quantificadores existenciais por eliminação, introduzindo constantes ou funções de Skolem);

5. Eliminar quantificadores universais e distribuir $or$ sobre $and$.



=== Exemplo de Prova por Resolução (Seção 9.5.3 — Coronel West)

Queremos provar $"Criminoso"("West")$ por contradição, acrescentando $not "Criminoso"("West")$ à base de cláusulas:



1. Resolver $(not "Americano"(x) or not "Arma"(y) or not "Vende"(x, y, z) or not "Hostil"(z) or "Criminoso"(x))$ com $not "Criminoso"("West")$ usando ${x \/ "West"}$:

   $

     not "Americano"("West") or not "Arma"(y) or not "Vende"("West", y, z) or not "Hostil"(z)

   $

2. Resolver com $"Americano"("West")$:

   $

     not "Arma"(y) or not "Vende"("West", y, z) or not "Hostil"(z)

   $

3. Resolver com $(not "Míssil"(x) or "Arma"(x))$ usando ${x \/ y}$:

   $

     not "Míssil"(y) or not "Vende"("West", y, z) or not "Hostil"(z)

   $

4. Resolver com $"Míssil"(M_1)$ usando ${y \/ M_1}$:

   $

     not "Vende"("West", M_1, z) or not "Hostil"(z)

   $

5. Resolver com $(not "Míssil"(x) or not "Possui"("Nono", x) or "Vende"("West", x, "Nono"))$ usando ${x \/ M_1, z \/ "Nono"}$:

   $

     not "Míssil"(M_1) or not "Possui"("Nono", M_1) or not "Hostil"("Nono")

   $

6. Resolver com $"Míssil"(M_1)$:

   $

     not "Possui"("Nono", M_1) or not "Hostil"("Nono")

   $

7. Resolver com $"Possui"("Nono", M_1)$:

   $

     not "Hostil"("Nono")

   $

8. Resolver com $(not "Inimigo"(x, "América") or "Hostil"(x))$ usando ${x \/ "Nono"}$:

   $

     not "Inimigo"("Nono", "América")

   $

9. Resolver com $"Inimigo"("Nono", "América")$:

   $

     square wide "(cláusula vazia — contradição!)"

   $



#pagebreak()



#align(center + horizon)[

  = Lista 1 — Resolução de Problemas por Busca (Capítulo 3)

]



#pagebreak()



_Resoluções de 8 de abril de 2026._



== Questão 1 — Encontro de Dois Amigos na Romênia

Dois amigos vivem em cidades diferentes de um mapa e movem-se simultaneamente para cidades vizinhas. O tempo para ir de $i$ até $j$ é $d(i, j)$, e quem chega primeiro espera o outro antes do próximo movimento.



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



*c) Existem mapas completamente conectados sem solução?*

*Sim*, por exemplo *grafos bipartidos* (ou mapas lineares/caminhos onde os amigos começam a uma distância ímpar). Como ambos se movem simultaneamente, a cada passo trocam de partição e nunca se encontram no mesmo vértice.



*d) Existem mapas em que toda solução exige visitar a mesma cidade duas vezes?*

*Sim*. Por exemplo, quando um amigo chega rapidamente ao ponto de encontro enquanto o outro ainda percorre uma estrada longa; o primeiro amigo pode precisar ir a uma cidade vizinha e voltar enquanto aguarda o segundo.



== Questão 2 — Missionários e Canibais

Três missionários e três canibais estão na margem esquerda de um rio com um barco que transporta 1 ou 2 pessoas. Em nenhuma margem o número de missionários (quando maior que zero) pode ser inferior ao de canibais.



*Formulação*:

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

*a)* _"A busca em profundidade sempre expande pelo menos tantos nós quanto a busca $A^*$ com uma heurística admissível."_ — *Falso*. A DFS segue até o fim de um ramo; em um cenário em que ela encontra o objetivo logo no primeiro ramo, expandirá menos nós do que o $A^*$ (que precisa garantir o caminho de menor custo).



*b)* _"$h(n) = 0$ é uma heurística admissível para o quebra-cabeças de 8 peças."_ — *Verdadeiro*. O custo é o número de movimentações (sempre $>= 0$), logo $h(n) = 0$ nunca superestima o custo real até o objetivo.



*c)* _"A busca em largura é completa mesmo se custos de passo iguais a zero forem permitidos."_ — *Verdadeiro*. Custo 0 significa que passar por uma aresta não altera o custo total, mas para a BFS importa apenas a quantidade de arestas (profundidade), mantendo a completude.



*d)* _"A distância de Manhattan é uma heurística admissível para movimentar uma torre de xadrez de A até B no menor número de movimentos."_ — *Falso*. Se $A$ e $B$ estão na mesma linha ou coluna a 3 casas de distância, a distância de Manhattan é 3, mas a torre precisa de apenas 1 movimento. Como $3 > 1$, superestima o custo.



== Questão 5 — Espaço de Estados $k -> 2k, 2k+1$

Dado o estado inicial $1$ e sucessores $2k$ (ação Esquerda, $E$) e $2k+1$ (ação Direita, $D$):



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

*a) A busca em largura (BFS) é um caso especial da busca de custo uniforme (UCS).*

*Verdadeiro*, pois a BFS corresponde à busca de custo uniforme quando todos os custos de passo são iguais (constantes positivos).



*b) A busca em profundidade (DFS) é um caso especial da busca em árvore de melhor escolha.*

*Verdadeiro*. Definindo a função de avaliação $f(n) = -d(n)$, onde $d(n)$ é a profundidade do nó $n$, à medida que $d(n)$ aumenta, $f(n)$ diminui. Assim, a busca de melhor escolha sempre expandirá o nó mais profundo primeiro.



*c) A busca de custo uniforme (UCS) é um caso especial da busca $A^*$.*

*Verdadeiro*. A UCS usa $f(n) = g(n)$ e o $A^*$ usa $f(n) = g(n) + h(n)$. Tomando $h(n) = 0$ para todo $n$, as duas buscas são equivalentes.



== Questão 7 — Execução Passo a Passo de $A^*$ (Sibiu até Vaslui)

Utilizando $f(n) = g(n) + h(n)$ com a tabela de distâncias em linha reta (SLD) da Figura 3.22 do livro-texto (com as abreviações: S = Sibiu, A = Arad, F = Fagaras, R = Rimnicu Vilcea, P = Pitesti, B = Bucareste, C = Craiova, G = Giurgiu, U = Urziceni, D = Drobeta, H = Hirsova, V = Vaslui, Z = Zerind, T = Timisoara, L = Lugoj, M = Mehadia, O = Oradea, E = Eforie):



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



_Resoluções de 12 de abril de 2026._



== Questão 1 — DFS, BFS e UCS em Grafo

Dado o grafo com nó inicial $S$, nó objetivo $G$ e desempate por ordem alfabética (busca em grafo):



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

Dado o grafo orientado com $h(S)=7, h(A)=5, h(B)=7, h(C)=4, h(D)=1, h(G)=0$ e arestas $(S,A,3), (S,B,1), (A,B,2), (A,C,2), (B,C,3), (C,D,4), (C,G,4), (D,G,1)$:



*a) A função heurística $h$ é admissível?*

*Sim*, pois não superestima o custo real mínimo até $G$ para nenhum nó:

- $D -> G$: custo real $1$, $h(D) = 1 <= 1$ (OK)

- $C -> G$: custo real $4$ (melhor que $C -> D -> G$ de custo $5$), $h(C) = 4 <= 4$ (OK)

- $A -> C -> G$: custo real $6$, $h(A) = 5 <= 6$ (OK)

- $B -> C -> G$: custo real $7$, $h(B) = 7 <= 7$ (OK)

- $S -> B -> C -> G$: custo real $8$, $h(S) = 7 <= 8$ (OK).



*b) A função heurística $h$ é consistente?*

Verificando a desigualdade triangular $h(n) <= c(n, p) + h(p)$ para todas as arestas:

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

Sejam $h_A$ e $h_B$ heurísticas admissíveis ($h_A(n) <= h^*(n)$ e $h_B(n) <= h^*(n)$):



*a) Quais são necessariamente admissíveis?*

- $h_A + h_B$: *Não* (pode chegar a $2 h^*(n) > h^*(n)$).

- $1/2 h_A$: *Sim*, pois $1/2 h_A <= h_A <= h^*$.

- $1/2 (h_A + h_B)$: *Sim*, pois $1/2 h_A + 1/2 h_B <= 1/2 h^* + 1/2 h^* = h^*$.

- $h_A times h_B$: *Não* (contraexemplo: $h_A = 2, h_B = 3, h^* = 4 ==> h_A times h_B = 6 > 4$).

- $min(h_A, h_B)$: *Sim*, pois o mínimo de dois valores $<= h^*$ é $<= h^*$.

- $max(h_A, h_B)$: *Sim*, pois ambos são $<= h^*$, logo o máximo também é $<= h^*$.



*b) Melhor heurística para o $A^*$ (expande menos nós)*:

*$max(h_A, h_B)$*. Desde que seja admissível, quanto maior o valor da heurística, mais informada ela é e menos nós o $A^*$ precisa expandir.



== Questão 4 — Busca Iterativa em Profundidade (IDS)

Seja $G_p$ o objetivo de menor profundidade e $G_c$ o objetivo de menor custo total em uma busca em árvore.



*a) Condições obrigatoriamente verdadeiras para todo nó $n$ expandido pela IDS*:

- $"prof"(n) <= "prof"(G_p)$ e $"prof"(n) <= "prof"(G_c)$, pois o algoritmo para assim que encontra $G_p$ (não expande níveis posteriores a $"prof"(G_p)$) e $"prof"(G_p) <= "prof"(G_c)$.



*b) Propriedades da IDS*:

- *É completa* em árvores com fator de ramificação finito (ao contrário da DFS tradicional, que pode se perder em ramos infinitos, a IDS visita todos os nós de nível $n$ antes de passar para $n + 1$).

- *Não* é estritamente mais rápida que a BFS em tempo puro (realiza trabalho repetido nos níveis rasos).

- *Usa menos espaço de memória* que a BFS: complexidade espacial $O(b d)$ contra $O(b^d)$ da BFS.



== Questão 5 — Problema das Torres de Hanói (4 Discos)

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



== Questão 6 — Comparação de Algoritmos e Heurísticas (H-1 a H-4)

Dado o grafo com nós $S, A, B, C, G_1, G_2, G_3$, arestas $(S,A,3), (S,B,1), (A,G_1,9), (A,C,4), (B,G_3,12), (C,G_1,5), (C,G_2,2)$, e tabela de heurísticas:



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



*Objetivos que podem ser retornados (com desempate aleatório na fronteira)*:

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



== Questão 7 — Busca Não Informada: Procurando uma Senha

Estado inicial: string vazia; ações: acrescentar `A`, `B` ou `C` (desempate alfabético). Senhas corretas: `AAACCC`, `ABBCC`, `BABAB`, `BCABACB`, `CBAC`, `CBACB`.



*a) Busca em profundidade limitada (LDFS)*:

- Com limite $l = 5$: as candidatas viáveis (comprimento $<= 5$) são `ABBCC`, `BABAB`, `CBAC`, `CBACB`. Como expande o ramo `A` inteiramente primeiro, retorna *`ABBCC`*.

- Com limite $l = 10$: todas as 6 senhas são viáveis. Como explora prefixos `AAA...` antes de `ABB...`, retorna *`AAACCC`*.



*b) Busca em largura (BFS)*:

Verifica todas as strings de tamanho 1, depois tamanho 2, etc. Logo, retorna a menor senha correta: *`CBAC`* (4 letras).



*c) Busca de custo uniforme (UCS)* com $"cost"(A)=1, "cost"(B)=2, "cost"(C)=3$:

A UCS encontra a senha de menor custo total:

- `AAACCC`: $3(1) + 3(3) = 12$

- `ABBCC`: $1 + 2(2) + 2(3) = 11$

- `BABAB`: $3(2) + 2(1) = 8$

- `BCABACB`: $3(2) + 2(3) + 2(1) = 14$

- `CBAC`: $2(3) + 2 + 1 = 9$

- `CBACB`: $2(3) + 2(2) + 1 = 11$



A senha retornada será *`BABAB`* (custo 8).



== Questão 8 — Busca Informada: Guloso e $A^*$

Dado o grafo com $h(S)=2, h(A)=1, h(B)=4, h(C)=1, h(G)=0$ e arestas $(S,A,1), (S,B,1), (A,C,2), (A,G,6), (B,C,1), (C,G,3)$:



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



== Questão 9 — Admissibilidade de Combinações de Três Heurísticas

Se $f(s), g(s), h(s)$ são admissíveis (ou seja, $<= c(s)$, o custo real):

- $f(s) + g(s) + h(s)$: *Não* (ex.: $f=8, g=9, h=10, c=11 ==> 27 > 11$).

- $frac(f(s), 6) + frac(g(s), 3) + frac(h(s), 2)$: *Sim* (combinação convexa com soma dos pesos $1/6 + 2/6 + 3/6 = 1$, logo $<= c(s)$).

- $frac(f(s) + g(s) + h(s), 3)$: *Sim* (média aritmética $<= c(s)$).

- $min(f, g, h)$ e $max(f, g, h)$: *Sim* (ambos $<= c(s)$).

- $f(s) dot g(s) dot h(s)$: *Não* (ex.: $f=9, g=8, h=7, c=10 ==> 504 > 10$).

- $min(f(s), g(s) + h(s))$: *Sim* (como $f(s) <= c(s)$, o mínimo nunca excede $f(s) <= c(s)$).

- $max(f(s), g(s) + h(s))$: *Não* (ex.: $c=6, f=5, g=4, h=3 ==> g + h = 7 > 6$).



== Questão 10 — Busca em Grafo (Desempate Alfabético)

Dado o grafo dirigido com arestas $(S,A,1), (S,B,2), (A,C,1), (A,D,1), (B,D,2), (B,G,5), (C,G,5), (D,G,2)$:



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



*b) Com uma heurística consistente, qual solução o $A^*$ encontra?*

Com uma heurística consistente, o $A^*$ em grafo garante encontrar a solução ótima (a mesma da UCS): $S -> A -> D -> G$.



== Questão 11 — Verdadeiro ou Falso ($h_2(s) = 2 times h_1(s)$)

Seja $h_1(s)$ uma heurística admissível e $h_2(s) = 2 times h_1(s)$:

- _"A solução encontrada pela busca em árvore $A^*$ com $h_2$ é garantida como uma solução ótima."_ — *Falso* (na busca em árvore, para garantir otimalidade, a heurística deve ser admissível, e $2 h_1$ pode superestimar o custo real).

- _"A solução encontrada pela busca em grafo $A^*$ com $h_2$ é garantida como uma solução ótima."_ — *Falso* (na busca em grafo, para garantir otimalidade sem reabertura, a heurística deve ser consistente — o que exige ser admissível).

