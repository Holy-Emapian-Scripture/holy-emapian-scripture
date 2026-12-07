#import "@preview/ctheorems:2.0.0": *
#import "@preview/lovelace:0.3.0": *
#import thm-state: thm-restate
#import thm-themes.ams: *
#show: thm-rules.with(
  qed-symbol: $square$,
)

#let theorem     = theorem.with(supplement: "Teorema")
#let proposition = proposition.with(supplement: "Proposição")
#let lemma       = lemma.with(supplement: "Lema")
#let conjecture  = conjecture.with(supplement: "Conjectura")
#let corollary   = corollary.with(supplement: "Corolário")
#let definition  = definition.with(supplement: "Definição")
#let example     = example.with(
  supplement: "Exemplo",
  base: "heading",
  counter: "Example",
)
#let problem     = problem.with(supplement: "Problema")
#let remark      = remark.with(supplement: "Observação")
#let claim       = claim.with(supplement: "Afirmação")
#let proof       = proof.with(supplement: "Demonstração")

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

#set heading(numbering: "1.1.1", supplement: "Seção")

#set math.equation(
  numbering: "(1)",
  supplement: none,
)
#show ref: it => {
  // provide custom reference for equations
  if it.element != none and it.element.func() == math.equation {
    // optional: wrap inside link, so whole label is linked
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

#align(center + top)[
  FGV EMAp

  João Pedro Jerônimo e José Thevez Gomes Guedes
]

#align(horizon + center)[
  #text(17pt)[
    Cálculo I
  ]
  
  #text(14pt)[
    Revisão para A1
  ]
]

#align(bottom + center)[
  Rio de Janeiro

  2026
]

#pagebreak()

#outline(title: [Sumário])

#pagebreak()

#align(center+horizon)[
  = Sequências <sequences>
]

#pagebreak()

== O que são sequências?
Antes de entrarmos nos conceitos do cálculo, podemos primeiro construir a intuição por trás deles com alguns conceitos mais simples!

#definition("Sequência")[
  Uma sequência é uma função cujo domínio é o conjunto dos números naturais. Ou seja, uma sequência é uma lista de números ordenados, que podem ser representados por uma função $f: NN -> RR$, onde $f(n) = a_n$, e $a_n$ é o $n$-ésimo termo da sequência.
]

#example[
  Um exemplo de sequência é a sequência
  $
    1, 1/2, 1/3, 1/4, 1/5, 1/6, 1/7, 1/8, 1/9, 1/10, ...
  $

  onde a função que representa essa sequência é $a_n = f(n) = 1/n$.
]

#example[
  Outro exemplo de sequência é a sequência
  $
    1, 0, 1, 0, 1, 0, 1, 0, 1, 0, ...
  $

  onde a função que representa essa sequência é
  $
    a_n = cases(
      1 "se" n=2k+1,
      0 "se" n=2k
    )

    =

    (1 + (-1)^(n-1))/2
  $
]

Ou seja, sequências são só uma lista de números que seguem algum tipo de padrão, padrão esse representado pela função $f(n)$.

== Sequências Limitadas

#definition("Sequência Limitada Superiormente")[
  Uma sequência é limitada superiormente, se existe um número real $M$ ($exists M in RR$) tal que $a_n <= M$ para todo $n in NN$ ($forall n in NN$)
]
#example[
  A sequência $a_n = 1/n$ é limitada superiormente por $M = 1$, pois nenhum termo da sequência é maior que 1. Ou seja, $a_n <= 1$ para todo $n in NN$
]

#definition("Sequência Limitada Inferiormente")[
  Uma sequência é limitada inferiormente, se existe um número real $m$ ($exists m in RR$) tal que $a_n >= m$ para todo $n in NN$ ($forall n in NN$)
]
#example[
  A mesma sequência $a_n = 1/n$ é limitada inferiormente por $m = 0$, pois nenhum termo da sequência é menor que 0. Ou seja, $a_n >= 0$ para todo $n in NN$. Perceba que, mesmo que os números fiquem cada vez menores, eles ficam *muito* próximos de $0$, mas nunca chegam a ser menores que $0$, essa noção será muito importante.
]

#example[
  A sequência $f(n) = 2n$ é uma sequência limitada inferiormente por $m = 2$, pois nenhum termo da sequência é menor que 2. Ou seja, $a_n >= 2$ para todo $n in NN$, mas não é limitada superiormente, pois os números vão crescendo infinitamente.
]

Então sequências limitadas são aquelas que possuem algum tipo de valor que limita os valores da sequência, seja por cima ou por baixo. Ou seja, a sequência não cresce infinitamente para cima ou para baixo.

== Sequências Convergentes
Sequências convergentes, de forma intuitiva, são aquelas que a sequência fica *cada vez mais próxima* de algum número real, chamado de *limite da sequência*. Antes de entrar em detalhes na definição formal, mas vamos olhar dois exemplos para fixar a ideia

#example[
  A sequência $a_n = 1/n$ converge para $0$. Ou seja, o limite da sequência é $0$, pois os números vão ficando cada vez mais próximos de $0$.
]

#example[
  A sequência $f(n) = (-1)^n$ não converge, pois os números da sequência ficam alternando entre $1$ e $-1$, eles não ficam _"comportados"_ perto de algum número real. Ou seja, não existe um limite para essa sequência.
]

Ou seja, se eu tenho um valor $L$ que minha sequência *não ultrapassa* (seja para cima ou para baixo), mas que *qualquer outro valor menor que esse, a sequência eventualmente ultrapassa*, então a sequência converge para $L$. Caso contrário, a sequência não converge.

#definition("Sequência Convergente")[
  Uma sequência ${a_n}$ é dita convergente ao número $L$ se
  $
    epsilon > 0, exists n_0 in NN "tal que" |a_n - L| < epsilon, forall n >= n_0
  $
]

*Minha nossa senhora*, o que é ese bando de coisa que ta escrito? Vamos por partes. Eu estou afirmando primeiramente que $epsilon > 0$, assim eu posso ter *qualquer* valor $epsilon$ desde que seja maior que $0$, então eu poderia ter $epsilon = 0.01$, $epsilon=0.00001$, $epsilon = 0.0000000000000000000000001$ e assim vai. Depois eu estou dizendo que existe algum $n_0$ nos naturais que a condição descrita depois passa a valer. Quando eu faço $|x-y|$, eu estou pegando a distância entre $x$ e $y$, por exemplo, se eu faço $|1-3|$, eu tenho uma distância de $2$ unidades, então $|a_n - L| < epsilon$ diz que a distância entre $a_n$ e $L$ é menor que $epsilon$, ou seja, a sequência está ficando cada vez mais próxima de $L$. E por fim, eu estou dizendo que isso vale para todo $n$ maior ou igual a $n_0$, ou seja, depois de algum ponto da sequência, todos os números da sequência ficam cada vez mais próximos de $L$. Essa condição de ser $<epsilon$ permite que a sequência fique cada vez mais próxima de $L$, mas nunca chegue a ser igual a $L$, como no exemplo de $1/n$, onde os números chegam cada vez mais perto de $0$, mas nunca chegam a ser $0$.

#figure(
  image("images/A1/convergent-sequence.jpg", width: 60%),
  caption: "Visualização dos termos da definição formal",
)

Pelos exemplos que eu passei, perceba que a segunda sequência *é limitada*, pois os valores sempre ficam no intervalo $[-1,1]$, mas ela *não é convergente*, isso nos dá um teorema bem importante (que não entrarei em detalhes da demonstração)

#theorem[
  Dada uma sequência ${a_n}$
  $
    {a_n} "convergente" => {a_n} "limitada"
  $
  mas a volta não vale, ou seja, uma sequência limitada não necessariamente é convergente.
]

== Primeira noção de limites
Conversamos que em uma sequência convergente, os números vão ficando cada vez mais próximos de um valor específico, muitas vezes *sem chegar nesse valor*, mas qualquer outro valor menor que esse em específico, a sequência eventualmente vai ultrapassá-lo. Podemos _"formalizar"_ isso com a seguinte notação:
$
  lim_(n -> infinity) a_n = L
$
onde $L$ é o valor que a sequência converge, ou seja, o limite da sequência. A notação $n -> infinity$ significa que estamos olhando para os valores da sequência quando $n$ fica cada vez maior. No entanto, como vimos antes, existem algumas sequências que divergem, ou até outras que podem convergir, mas tem um padrão estranho. Por conta disso, existe um teorema interessante

#theorem("Convergência das subsequências")[
  $
    {a_n} "convergente" <=> "toda subsequência" {a_n_k} "convergente" e "com o mesmo limite"
  $
]

#example[
  Vamos analisar a sequência
  $
    f(n) = 1/2^n + (-1)^n
  $
  dentro dessa sequência, existem duas subsequências, uma que pega os valores de $n$ pares e outra que pega os valores de $n$ ímpares.
  $
    f(n) = cases(
      1/2^n - 1 "se" n=2k+1,
      1/2^n + 1 "se" n=2k
    )
  $
  A subsequência de termos ímpares converge para $-1$, enquanto a subsequência de termos pares converge para $1$, ou seja, a sequência *não possui limite*
]

== Sequências Monótonas
Sequências monótonas são aquelas que sempre crescem ou sempre decrescem, ou seja, elas não oscilam. Por exemplo, a sequência $1/n$ é monótona decrescente, pois os números vão ficando cada vez menores, enquanto a sequência $2n$ é monótona crescente, pois os números vão ficando cada vez maiores.

#definition("Sequência Crescente")[
  Uma sequência ${a_n}$ é dita crescente se $a_n <= a_(n+1)$ para todo $n in NN$.
]

#definition("Sequência Decrescente")[
  Uma sequência ${a_n}$ é dita decrescente se $a_n >= a_(n+1)$ para todo $n in NN$.
]

Essa propriedade de monotonicidade da origem a dois teoremas fáceis de se visualizar

#theorem[
  Se uma sequência ${a_n}$ é crescente e limitada superiormente, então ela converge.
  $
    lim_(n -> infinity) a_n = sup {a_n}
  $
]

#theorem[
  Se uma sequência ${a_n}$ é decrescente e limitada inferiormente, então ela converge.
  $
    lim_(n -> infinity) a_n = inf {a_n}
  $
]

É fácil de visualizar isso. Vamos pegar o caso de ela ser crescente e limitada superiormente. Como ela é limitada superiormente, existe algum valor $M$ que a sequência não ultrapassa, e como ela é crescente, os números vão ficando cada vez maiores, então eventualmente a sequência vai ficar cada vez mais próxima de $M$, ou seja, ela converge para $M$. O mesmo raciocínio vale para o caso de uma sequência decrescente e limitada inferiormente.

== Operações básicas com limites iniciais
Sejam duas sequências ${a_n}$ e ${b_n}$, e que elas convergem para $a$ e $b$, respectivamente. Então podemos fazer algumas operações básicas com os limites dessas sequências.

- ${a_n + b_n}$ é convergente e $lim_(n -> infinity) (a_n + b_n) = a + b$
- $a_n dot b_n$ é convergente e $lim_(n -> infinity) a_n dot b_n = a dot b$
- Se $b_n != 0$ para todo $n$, então $1 / b_n$ é convergente e $lim_(n -> infinity) 1 / b_n = 1/b$

Quando as sequências divergem, também temos algumas propriedades! Quando a sequência não converge, ou seja, seus valores vão crescendo (ou decrescendo) indefinidamente, colocamos a seguinte notação
$
  lim_(n -> infinity) a_n = infinity "ou" -infinity
$

Para as próximas propriedades, considere que $lim_(n->infinity) a_n = infinity$

- Se $b_n >= a_n space forall n >= k$, então $lim_(n->infinity) a_n = infinity => lim_(n->infinity) b_n = infinity$

- Seja ${b_n}$ tal que $lim_(n->infinity) b_n = infinity$ então $lim_(n->infinity) (a_n + b_n) = infinity$ e $lim_(n - infinity) a_n b_n = infinity$

- Se $lim_(n->infinity) c_n = c$, então $lim_(n->infinity)(c_n + a_n) = infinity$

- Se $lim_(n->infinity) c_n = c$ e $c>0$, então $lim_(n->infinity)(c_n dot a_n) = infinity$

- $lim_(n->infinity) 1/a_n = 0$

- Se $lim_(n->infinity) a_n = 0$ e $a_n > 0$ para todo $n$, então $lim_(n->infinity) 1/a_n = infinity$

=== Casos problemáticos
No entanto, nem todas as formulações de limites são intuitivas e simples, nós temos a presença de alguns *casos problemáticos*

Vamos supor que duas sequências tendem ao infinito, parece ser intuitivo pensar que $infinity - infinity = 0$ correto? Mas na verdade isso não é verdade! Vamos ter por exemplo $a_n = n + c$ e $b_n = n$, ambas $-> infinity$ quando $n->infinity$, porém
$
  a_n - b_n = c => a_n - b_n -> c
$
agora olhando o caso $a_n = 2n$ e $b_n = n$, ambas $-> infinity$ quando $n->infinity$, porém
$
  a_n - b_n = n => a_n - b_n -> infinity
$
que é um resultado diferente do anterior

Então $infinity - infinity$ é o que chamamos de *indeterminação*, ou seja, não podemos determinar o valor do limite diretamente, precisamos de algum tipo de *truque* ou *refatoração* para achar o limite.

O mesmo vale para $0 dot infinity$, vejamos dois casos que dão resultados diferentes. Vamos supor que $a_n = 1/n$ e $b_n = c dot n$, então
$
  a_n dot b_n = c => a_n dot b_n -> c
$
agora suponha que $a_n = 1/n$ e $b_n = n^2$, então
$
  a_n dot b_n = n => a_n dot b_n -> infinity
$
ou seja, $0 dot infinity$ é também uma indeterminação.

Por último, outro caso problemático é quando temos $infinity / infinity$, vejamos dois casos que dão resultados diferentes. Vamos supor que $a_n = n$ e $b_n = c dot n$, então
$
  a_n / b_n = 1/c => a_n / b_n -> 1/c
$
agora suponha que $a_n = n^2$ e $b_n = n$, então
$
  a_n / b_n = n => a_n / b_n -> infinity
$
ou seja, $infinity / infinity$ é também uma indeterminação.

Outra indeterminação é $0/0$, vejamos dois casos que dão resultados diferentes. Vamos supor que $a_n = 1/n$ e $b_n = 1/n^2$, então
$
  a_n / b_n = n => a_n / b_n -> infinity
$
agora suponha que $a_n = 1/n^2$ e $b_n = 1/n$, então
$
  a_n / b_n = 1/n => a_n / b_n -> 0
$
ou seja, $0/0$ é também uma indeterminação.

#pagebreak()

#align(center+horizon)[
  = Limites
]

#pagebreak()

== Introdução
Agora que já entendemos o conceito de limites em sequências, podemos estender esse conceito para funções. A ideia é a mesma, mas agora estamos olhando para o comportamento da função quando $x$ se aproxima de algum valor específico, ou até mesmo quando $x$ tende ao infinito. Agora que passamos pelas definições assustadoras e compreendemos elas um pouco melhor, vamos olhar para o conceito de limites de funções.

#definition("Limite")[
  $
    forall epsilon > 0, exists delta > 0 "tal que, se" 0 < |x - a| < delta "então" |f(x) - L| < epsilon
  $
]<limit-definition>

O que *diabos* é isso que eu estou vendo? Na verdade é bem mais simples do que parece. Em síntese, o que esse enunciado diz é: *para qualquer valor de $x$ dentro do intervalo $(a-delta, a+delta)$, o valor de $f(x)$ estará dentro do intervalo $(L-epsilon, L+epsilon)$*. E lembra que a gente ta sempre olhando para $delta$ e $epsilon$ beeeeem pequenininhos, mas diferentes de $0$? Isso quer dizer que, conforme eu vou aproximando do valor $a$ (vou diminuindo $delta$), o valor de $f(x)$ vai ficando cada vez mais próximo de $L$ (diminuindo $epsilon$). E por fim, a condição de $0 < |x - a|$ quer dizer que eu não posso pegar o valor de $x = a$, ou seja, eu não posso olhar para o valor da função no ponto $a$, mas sim para os valores próximos a ele.

Veja a função a seguir:
$
  f(x) = x^2 quad f: RR\\{0} -> RR
$
essa restrição que adicionamos no domínio da função (sem o valor $0$), faz com que a função *não esteja definida em $0$*.

#figure(
  image("images/A1/x2-with-discontinuity.png", width: 60%),
  caption: [Gráfico de $f(x) = x^2$ com $|x|>0$. O ponto vermelho mostra a descontinuidade em $(0,0)$, ou seja, $f(0)$ não é definido]
)<x2-with-discontinuity>

No entanto, mesmo que a função não esteja definida em $0$, não quer dizer que o limite da função não esteja definido! A ideia é que, como você pode ver na @x2-with-discontinuity, se você vai aproximando o $x$ de $0$ (mas sem fazer com que $x=0$), a função fica cada vez mais próxima de $0$, de forma que
$
  lim_(x->0) f(x) = 0
$
mesmo que $f(0)$ *não seja definida*. Eu falei que esse limite existe de forma intuitiva, mas como resolvemos pela definição? Pela @limit-definition, temos que:
$
  forall epsilon > 0, space exists delta > 0: quad 0 < |x - 0| < delta => |x^2 - 0| < epsilon
$
aqui nós estamos analisando o candidato $L=0$. A condição $|x| > 0$ ja tá excluindo a descontinuidade $x=0$. Vamos partir do que queremos verificar:
$
  |x^2| &< epsilon    \

  |x|^2 &< epsilon    \

  |x| &< sqrt(epsilon)
$
isso nos sugere escolher $delta = sqrt(epsilon)$. Lembrando que eu posso fazer essa escolha porque a única restrição que nós temos é que $epsilon>0$ e $delta>0$, então eu posso escolher um $delta$ e um $epsilon$ que me ajudem desde que essas condições não sejam violadas. Sendo então $epsilon > 0$ e $delta = sqrt(epsilon) > 0$, se $0<|x|<delta$ então
$
  |x^2 - 0| = |x|^2 < delta^2 = epsilon
$
portanto
$
  lim_(x->0) x^2 = 0
$
O roteiro é bem simples, você manipula $|f(x) - L| < epsilon$ até aparecer $|x-a|$, depois escolhe $delta$ em função de $epsilon$ e, por fim, verifica se a escolha de $L$ funciona.

== Propriedades
Os limites parecem bacanas, mas ter que fazer sempre esse processo de escolher um $L$, aí escolher $delta$ e $epsilon$ parece ser um porre pra funções mais complicadas, deve ter algumas propriedades que ajudam, não? E tem várias! Vamos enunciar e demonstrar algumas delas

A primeira delas, que vai nos ajudar a entender algumas coisas das próximas, é que, se a função é contínua
$
  lim_(x->a) f(x) = f(a)
$

Ou seja, pra eu calcular o limite de uma função, eu posso substituir o valor na função e resolver ela (por isso que quando fizemos $lim_(x->0) x^2$ o resultado foi $0$, pois $0^2 = 0$). Você pode ta se perguntando: _"Como assim função contínua? O que é isso?"_, mas jajá a gente volta nesse ponto, por enquanto, interprete todas as funções como contínuas.

Com isso em mente, podemos ver outras propriedades muito interessantes que os limites tem.

#proposition([Limite da Soma de Funções])[
  Dadas duas funções $f(x)$ e $g(x)$, temos que
  $
    lim_(x->a) [f(x)+g(x)] = lim_(x->a) f(x) + lim_(x->a) g(x)
  $
]<limit-of-sums>
#proof[
  Vamos assumir que $lim_(x->a) f(x) = L_F$ e $lim_(x->a) g(x) = L_G$ e são bem definidos. Aqui nós vamos seguir o mesmo passo lógico que fizemos para verificar que $0$ era o limite de $x^2$ com $x->0$. Vamos analisar se $L_F + L_G$ é um candidato que satisfaz as restrições da função. Pela @limit-definition, temos
  $
    |f(x)+g(x)-L_F-L_G| < epsilon
  $
  e queremos provar que isso é verdade! Pela desigualdade triangular ($|a+b|<=|a|+|b|$), temos que
  $
    |(f(x)-L_F)+(g(x)-L_G)| <= |f(x)-L_F| + |g(x)-L_G|
  $
  Por conta que $L_F$ e $L_G$ são os limites da função, eu posso escolher um $epsilon$ qualquer de forma que elas sejam menores. Por coveniência, vou escolher de forma que:
  $
    0 < |f(x)-L_F| < epsilon/2    \

    0 < |g(x)-L_G| < epsilon/2    \
  $
  Dessa forma, vamos ter que
  $
    |(f(x)-L_F)+(g(x)-L_G)| <= |f(x)-L_F| + |g(x)-L_G| < epsilon
  $
  Assim, provamos que $lim_(x->a) [f(x)+g(x)] = lim_(x->a) f(x) + lim_(x->a) g(x)$
]

#example[
  Queremos saber
  $
    lim_(x->2) (x^2 + 3x)
  $
  temos então que
  $
    lim_(x->2) x^2 = 4    \

    lim_(x->2) 3x = 6
  $
  logo, pelo @limit-of-sums
  $
    lim_(x->2) (x^2 + 3x) = 4+6 = 10
  $
]

#proposition([Limite de uma Função por um Escalar])[
  Seja $k in RR$ e $f$ uma função, temos que
  $
    lim_(x->a) k f(x) = k dot lim_(x->a) f(x)
  $
]<limit-of-func-dot-real>
#proof[
  Pela @limit-definition, podemos escolher um valor de $epsilon$ que seja conveniente, escolhemos então:
  $
    |k f(x) - k L| < epsilon / (|k| + 1)    \
  $
  esse $+1$ evita que precisamos analisar $|k|=0$ separadamente. Para esses valores de $x$,
  $
    |k f(x) - k L| = |k| |f(x) - L| <= |k| (epsilon / (|k|+1)) < epsilon 
  $
  logo
  $
    lim_(x->a) k f(x) = k dot lim_(x->a) f(x)
  $
]

#example[
  Queremos saber o limite de
  $
    lim_(x->3) 5 x^2
  $
  como $lim_(x->3) x^2 = 9$, temos que
  $
    lim_(x->3) 5 x^2 = 5 dot 9 = 45
  $
]

#corollary([Limite da Diferença de Funções])[
  Sejam $f(x)$ e $g(x)$ duas funções, temos que
  $
    lim_(x->a) [f(x)-g(x)] = lim_(x->a) f(x) - lim_(x->a) g(x)
  $
]<limit-of-diffs>
#proof[
  Chamando $h(x) = -g(x)$, temos que
  $
    lim_(x->a) [f(x)-g(x)] = lim_(x->a) [f(x)+h(x)]
  $
  pelo @limit-of-sums:
  $
    lim_(x->a) [f(x)+h(x)] = lim_(x->a)f(x) + lim_(x->a)h(x)
  $
  e pelo @limit-of-func-dot-real
  $
    lim_(x->a) h(x) = - lim_(x->a) g(x)
  $
  logo:
  $
    lim_(x->a) [f(x)-g(x)] = lim_(x->a) f(x) - lim_(x->a) g(x)
  $
]

#example[
  Queremos saber o limite de
  $
    lim_(x->1) (x^3 - 4x)
  $ 
  como
  $
    lim_(x->1) x^3 = 1
  $
  e
  $
    lim_(x->1) 4x = 4
  $
  temos que
  $
    lim_(x->1) (x^3 - 4x) = 1 - 4 = -3
  $
]

#proposition([Limite da Multiplicação de Funções])[
  Sejam $f$ e $g$ duas funções, temos que
  $
    lim_(x->a)[f(x) dot g(x)] = lim_(x->a) f(x) dot lim_(x->a) g(x)
  $
]<limit-of-multiplication>
#proof[
  Nomeando $lim_(x->a) f(x) = L_F$ e $lim_(x->a) g(x) = L_G$, perceba que:
  $
    (f(x) - L_F)(g(x) - L_G) = f(x)g(x) - g(x)L_F - f(x)L_G + L_F L_G
  $
  rearranjando:
  $
    f(x) g(x) = (f(x) - L_F)(g(x) - L_G) + g(x)L_F + f(x)L_G - L_F L_G
  $
  Aplicando o limite e utilizando do @limit-of-sums e @limit-of-func-dot-real, temos então
  $
    lim_(x->a) f(x)g(x) = lim_(x->a)(f(x) - L_F)(g(x) - L_G) + L_F lim_(x->a)g(x) + L_G lim_(x->a)f(x) - L_F L_G
  $
  Como $lim_(x->a)(f(x) - L_F)(g(x) - L_G) = 0$ (já vamos provar, só para não perder o raciocínio), temos então que
  $
    lim_(x->a) f(x)g(x) = L_F L_G + L_F L_G - L_F L_G = L_F L_G
  $

  Agora vamos mostrar que $lim_(x->a)(f(x) - L_F)(g(x) - L_G) = 0$. Pela @limit-definition, temos
  $
    |(f(x)-L_F)(g(x)-L_G)| < epsilon => |(f(x)-L_F)| |(g(x)-L_G)| < epsilon
  $
  Como $L_F$ e $L_G$ são os limites de $f(x)$ e $g(x)$, vamos escolher:
  $
    |f(x)-L_F-0| < sqrt(epsilon)    \
    |g(x)-L_G-0| < sqrt(epsilon)    \
  $
  Logo:
  $
    |f(x)-L_F| |g(x)-L_G| < epsilon
  $
]

#example[
  Voltemos ao exemplo mais simples! Queremos
  $
    lim_(x->3) x^2
  $
  Como $lim_(x->3) x = 3$, então
  $
    lim_(x->3) x^2 = 3 dot 3 = 9
  $
]

#proposition([Limite de um Real elevado a uma Função])[
  Seja $b > 0 in RR$ e $f$ uma função, temos que
  $
    lim_(x->a) b^(f(x)) = b^(lim_(x->a) f(x))
  $
]<limit-of-real-powered-by-fx>
#proof[
  Vamos nomear $lim_(x->a) f(x) = L$. Também vamos utilizar do fato que, se $b > 1$, então
  $
    b^(1/n) -> 1 quad n->infinity
  $

  Caso $b>1$: Dado $epsilon>0$, tome $n$ tal que $b^(1/n) - 1 < epsilon/(b^L)$. Pela @limit-definition, temos que
  $
    |f(x) - L| < 1/n
  $
  Pela monotonicidade em $b^h$ ($b^h$ é uma função crescente), temos que, com $h = f(x)-L$:
  $
    b^(-1/n) < b^h < b^(1/n)
  $
  Como $1-b^(-1/n) <= b^(1/n) - 1$, temos que $|b^h - 1| < b^(1/n) - 1$, portanto
  $
    |b^(f(x)) - b^(L)| = b^L |b^h - 1| < epsilon
  $

  Caso $b=1$ a função é constante

  Caso $b<1$, utilize
  $
    b^(f(x)) = (1/b)^(-f(x))
  $
  e aplique a mesma lógica do caso $b>1$
]

#example[
  Queremos saber
  $
    lim_(x->2) 3^(x^2 - 1)
  $
  como
  $
    lim_(x->2) x^2 - 1 = 3
  $
  então
  $
    lim_(x->2) 3^(x^2 - 1) = 3^3 = 27
  $
]

#corollary([Limite de Funções elevadas a uma Potência])[
  Seja $f$ uma função e $r in RR$, temos que
  $
    lim_(x -> a) f(x)^r = (lim_(x->a) f(x))^r
  $
]<limit-of-function-to-real-power>
#proof[
  Chamando $lim_(x -> a) f(x) = L$, sabemos que:
  $
    a^b = e^(ln(a) dot b)
  $
  logo
  $
    lim_(x -> a) f(x)^r = lim_(x->a) e^(ln(f(x)) dot r)
  $
  então pelo @limit-of-real-powered-by-fx, vamos ter que
  $
    lim_(x -> a) f(x)^r = e^(r dot ln( L )) = L^r
  $
]

#example[
  Queremos saber
  $
    lim_(x->1) (2x + 1)^4
  $
  sabemos que
  $
    lim_(x->1) 2x + 1 = 3
  $
  logo
  $
    lim_(x->1) (2x + 1)^4 = 3^4 = 81
  $
]

#corollary([Limite da Divisão de Funções])[
  Sejam $f$ e $g$ duas funções, temos
  $
    lim_(x->a) [(f(x))/(g(x))] = (lim_(x->a)f(x))/(lim_(x->a)g(x))
  $
]<limit-of-divisions>
#proof[
  Chamando $lim_(x->a)f(x) = L_F$ e $lim_(x->a)g(x) = L_G$, defina também $h(x) = 1\/g(x)$. Temos então pelo @limit-of-multiplication que
  $
    lim_(x->a) [f(x) / g(x)] = lim_(x->a) f(x) h(x) = lim_(x->a) f(x) lim_(x->a) 1/g(x)
  $
  como $1/g(x)$ = $(g(x))^(-1)$, então pelo @limit-of-function-to-real-power:
  $
    lim_(x->a) 1/(g(x)) = 1/(L_G)
  $
  logo
  $
    lim_(x->a) [(f(x))/(g(x))] = (L_F)/(L_G)
  $
]

#example[
  Queremos saber
  $
    lim_(x->0) (e^x)/(x + 2)
  $
  como
  $
    lim_(x->0) e^x = 1
  $
  e
  $
    lim_(x->0) x + 2 = 2
  $
  temos que
  $
    lim_(x->0) (e^x)/(x + 2) = 1/2
  $
]

== Continuidade e Limites Laterais
Veja a imagem a seguir

#figure(
  image("images/A1/lateral-limits-example.png", width: 40%),
  caption: [
    Gráfico da função $f(x) = x^2 + 1$ para $x<0$ e $f(x) = -x^2 +3$ para $x>=0$
  ]
)<discontinuous-functino-example>

Perceba que o gráfico dessa função é todo quebrado, ela da um salto irregular. Essa é a noção *intuitiva* de uma função *descontínua*. Imagine que você vai desenhar o gráfico de uma função, se em algum momento, você precisa *tirar o lápis do papel*, então a função *é descontínua*, e o local que você precisou tirar o lápis é chamado de *ponto de descontinuidade*. No exemplo da @discontinuous-functino-example, o ponto de descontinuidade é $x=0$, pois quando a gente chega em $x=0$, a gente tira o lápis do papel de $y=1$ para $y=3$ e então continuamos o gráfico.

Existe uma definição formal para funções contínuas, e é a seguinte

#definition([Função Contínua])[
  Seja $f: D -> RR$ e $a in D$, dizemos que $f$ é *contínua em $a$* se
  $
    forall epsilon > 0, space exists delta > 0, space forall x in D: quad |x-a| < delta => |f(x)-f(a)| < epsilon
  $
  e dizemos que $f$ é contínua se ela for contínua $forall a in D$
]<continuous-function>

A ideia da definição é que se a gente escolhe um $epsilon>0$ muito pequeno (tão pequeno quanto quisermos), então vai existir algum valor $delta > 0$ que vai fazer que, para todos os valores de $x$ dentro do intervalo $(a-delta, a+delta)$, o valor $f(x)$ vai tá dentro do intervalo $(f(a)-epsilon,f(a)+epsilon)$.

Perceba que a @continuous-function é muito parecida com a @limit-definition. O que diferencia é que a definição de limite pergunta pra onde a função $f$ vai quando $x$ se aproxima de $a$, enquanto a definição de continuidade pergunta, além disso, se $f$ de fato chega no ponto $f(a)$. Com essa definição, agora conseguimos mostrar o porquê podemos só substituir os pontos $x$ por $a$ quando calculamos o limite!

#theorem[
  Se $f$ é contínua em $a$ se, e somente se
  $
    lim_(x->a) f(x) = f(a)
  $
]<limit-of-continuous-function>
#proof[
  ($==>$) Seja $epsilon > 0$, pela continuidade, existe $delta > 0$ tal que, para todo $x in D$, temos
  $
    |x-a| < delta => |f(x)-f(a)| < epsilon
  $
  Em particular, se $x in D$ e $0 < |x-a| < delta$, então $|x-a| < delta$ de qualquer forma, portanto $|f(x)-f(a)| < epsilon$, que é justamente a definição de limite com $L = f(a)$.

  ($<==$) Se $lim_(x->a) f(x) = f(a)$, o mesmo $delta$ serve para os pontos com $0 < |x-a| < delta$, e o ponto que falta, $x=a$, satisfaz $|f(a)-f(a)| = 0 < epsilon$, assim, para $a in D$, temos que $f$ é contínua em $a$
]

Então se quiséssemos saber
$
  lim_(x->2) (x^2 + 4x - 3)
$
basta fazer
$
  (2)^2 + 4 dot 2 - 3 = 4 + 8 - 3 = 9
$

Só que fazer essas contas e analisar essa definição sempre é meio complicado, será que tem alguma coisa que ajude a gente a ver essa questão de continuidade? Na verdade sim! Voltando para a @discontinuous-functino-example, e analisando $x=0$, você pode ver como, do lado direito, a função vai pra um canto e pelo lado esquerdo ela vai para outro. Com essa noção, podemos definir os *limites laterais*

#definition([Limite Lateral])[
  Seja $f: D -> RR$

  Limite à direita $lim_(x->a^+) f(x) = L$ quando
  $
    forall epsilon > 0, space exists delta > 0, space forall x in D: quad 0 < x - a < delta => |f(x)-L| < epsilon
  $

  Limite à esquerda $lim_(x->a^-) f(x) = L$ quando
  $
    forall epsilon > 0, space exists delta > 0, space forall x in D: quad 0 < a-x < delta => |f(x)-L| < epsilon
  $
]<lateral-limit-definition>

Perceba que na @limit-definition, nós analisamos todos os números no intervalo $(a - delta, a+delta)$, só que para os limites laterais, a gente pega só os valores à esquerda ou à direita. Com essa definição, o teorema a seguir é trivial

#proposition[
  $
    lim_(x->a) f(x) = L <=> lim_(x->a^-) f(x) = lim_(x->a^+) f(x) = L
  $
]<lateral-limit-equality-condition>

Ou seja, para que o limite da função no ponto $a$ exista, a função tem que se aproximar de $L$ tanto pela esquerda quanto pela direita. Analisando a @discontinuous-functino-example no ponto $x=0$, a gente tem que
$
  lim_(x->0^-) f(x) = 0^2 + 1 = 1   \

  lim_(x->0^+) f(x) = -0^2 + 3 = 3
$

Dessa forma, o limite não existe, como o limite não existe, o @limit-of-continuous-function *não vale*, ou seja, *a função é descontínua em $x=a$*.

Com essas definições, conseguimos classificar os pontos de descontinuidade em *dois tipos*.

- *Descontinuidades Removiveis*: Os limites laterais em $x=a$ existem, chamemos de $L$, no entanto, eles são *diferentes* de $f(a)$ (ou $f(a) != L$ ou $f(a)$ não está definido). Um bom exemplo é o da @x2-with-discontinuity

- *Descontinuidades Não-Removiveis*: São as descontinuidades "de salto", quando os limites laterais *são diferentes*, ou seja, o limite em $x=a$ *não existe*. Como, por exemplo, a função da @discontinuous-functino-example

== Teorema do Valor Intermediário
Agora vamos começar a entrar na parte interessante do cálculo. Esse teorema tem um enunciado estranho, mas a sua ideia é simples e intuitiva, tanto que você pode até se perguntar: _"E isso lá precisa de demonstração? Parece ser tão trivial"_, mas na matemática até as afirmações mais óbvias precisam ser demonstradas né.

#theorem([Teorema do Valor Intermediário (TVI)])[
  Seja $f: [a,b] -> RR$ contínua com $f(a) != f(b)$ e $f(a) < k < f(b)$, então $exists c in (a,b)$ com $f(c) = k$
]<tvi>
#proof[
  Considere o conjunto
  $
    S = {x in [a,b]: f(x) < k}
  $
  $S$ não é vazio, pois $a in S$, e é limitado superiormente por $b$. Seja $c = sup S in [a,b]$, vamos descartar as duas alternativas e chegar que $f(c)=k$

  Se $f(c) < k$, então $c < b$, pois $f(b) > k$. Tomando $epsilon = k - f(c)$, na continuidade, obtemos $f(x) < k$ para todo $x in [a,b]$ próximo de $c$. Logo, há pontos de $S$ à direita de $c$, o que contradiz $c$ ser a cota superior

  Se $f(c) > k$, tomando $epsilon = f(c)-k$, existe $delta > 0$ tal que $f(x) > k$ para todo $x in [a,b]$ com $|x-c| < delta$. Assim, nenhum ponto de $S$ está em $(c-delta, c]$ e $c - delta$ também é cota superior de $S$, o que contradiz $c$ ser a menor

  Portanto $f(c) = k$
]

O enunciado parece complicado, mas ele só ta me dizendo que, se $f$ é uma função contínua, e $k$ é um valor entre $f(a)$ e $f(b)$, existe algum valor entre $a$ e $b$ que me da $f(c) = k$. Mas esse teorema tem alguma utilidade? Na verdade tem! E é a partir dele que criamos *algoritmos de raízes de funções*

A ideia é que, dada uma função qualquer $f$, selecionamos um intervalo $(a,b)$ de forma que $f(a)<0$ e $f(b)>0$. Pelo @tvi, existe algum valor $c$ entre $(a,b)$ que faz que $f(c)=0$, ou seja, $c$ é uma *raíz* de $f$.

#figure(
  image("images/A1/cubic-graph.png", width: 30%),
  caption: [Gráfico da função $f(x) = x^3 - 4x + 1$]
)<x3-minus-4x-plus-1>

Lembra da intuição de continuidade? Onde eu desenho o gráfico sem tirar a caneta do papel? A ideia que esse teorema formaliza é que, se eu começo a desenhar o gráfico em baixo do eixo $x$ ($f(a)<0$) e vou desenhando até chegar em cima do eixo $x$, sem tirar a caneta do papel ($f(b)>0$), em algum momento, eu vou ter que passar a caneta no eixo $x$, de forma que aonde eu passo a caneta, eu tenho a raíz da minha função. Veja por exemplo a @x3-minus-4x-plus-1.

Em algoritmos para achar raízes de funções, eles pegam um intervalo com essa característica que descrevi ($(a,b)$ com $f(a) < 0 < f(b)$) e vão mexendo em cada extremidade do intervalo, aumentando ou diminuindo conforme os valores de $f(a)$ e $f(b)$ vão se aproximando ou se distanciando de $0$.

== Limites Infinitos
Lembra quando falamos de séries que o limite de uma série podia ir pro infinito? Tipo quando fazíamos
$
  lim_(n->infinity) n = infinity
$
e isso queria dizer que a série divergia? Isso também acontece com funções. Tome por exemplo a seguinte função
$
  f(x) = 1/x
$
e veja o seu gráfico

#figure(
  image("images/A1/one-over-x.png", width: 41%)
)

Perceba que, conforme $x$ se aproxima de $0$ pelo lado direito (valores positivos), a função explode para o infinito (positivo), e quando os valores são próximos de $0$ pela esquerda (valores negativos), a função explode para o infinito também (negativo), ou seja
$
  lim_(x->0^-) 1/x = - infinity     \

  lim_(x->0^+) 1/x = +infinity
$

E perceba também que, quando fazemos $x$ ir para o infinito a função converge
$
  lim_(x->+infinity) 1/x = lim_(x -> -infinity) 1/x = 0
$

== Teorema do Confronto
Outro teorema que vai nos ajudar muito é o do *confronto* ou do *sanduíche*. A ideia é que a gente não conhece o limite $L$ de uma função $f$, só que naquele ponto, outras duas funções $g$ e $h$ tem um limite bem definido, não só isso, como naquela região, $f$ ta *sempre* entre $g$ e $h$. A ideia é que se minha função $f$ ta sempre entre essas duas, e ambas convergem pra um valor $L$, então $f$ também vai convergir pra esse valor $L$

#theorem([Teorema do Confronto])[
  Sejam $f, g, h: D -> RR$, suponha que exista $r > 0$ tal que, para todo ponto $x in D$ com $0 < |x - a| < r$ vale
  $
    g(x) <= f(x) <= h(x)
  $
  Se
  $
    lim_(x->a) g(x) = lim_(x->a) h(x) = L
  $
  então
  $
    lim_(x->a) f(x) = L
  $
]<confront-theorem>
#proof[
  Seja $epsilon > 0$, como $g(x) -> L$ e $h(x) -> L$, existem $delta_g, delta_h > 0$ tais que, para $x in D$
  $
    0 < |x-a| < delta_g => L - epsilon < g(x) < L + epsilon     \

    0 < |x-a| < delta_h => L - epsilon < h(x) < L + epsilon
  $

  Tome então $delta = min{r, delta_g, delta_h}$. Se $x in D$ e $0 < |x-a| < delta$, valem as duas desigualdades acima e também $g(x) <= f(x) <= h(x)$. Logo
  $
    L - epsilon < g(x) <= f(x) <= h(x) < L + epsilon
  $
  Portanto, $|f(x)-L| < epsilon$, ou seja, $lim_(x->a) f(x) = L$
]

Não vou dar um exemplo de utilização desse teorema agora, pois na próxima seção, vamos utilzar ele de forma magnífica para resolver uma indeterminação.

== Indeterminações e Limites Fundamentais
Vimos na @sequences que alguns limites dão *indeterminados*, ou seja, não conseguimos dizer com certeza seu valor. Por exemplo:
$
  lim_(x->infinity) (1/x) / (1/x)
$
substituindo $x$ direto, teríamos
$
  0/0
$
só que é óbvio ver que a expressão se simplifica para $1$. Nessa seção, vamos ver algumas indeterminações famosas com resultados *não-triviais*, mas *finitos*

#proposition[
  $
    lim_(x->0) (sin(x)/x) = 1
  $
]<limit-of-sinx-over-x>
#proof[
  Substituindo direto, o resultado nos dá $0/0$. Para acharmos o valor desse limite, vamos analidar o círculo trigonométrico.

  #figure(
    image("images/A1/circulo-trigonometrico.png", width: 50%)
  )

  Sendo $x$ o ângulo destacado em cinza e chamando o ponto $(1,0) = F$, perceba que o triângulo $D A F$ tem área
  $
    sin(x) / 2
  $
  Pois a base é $1$ e a altura é $sin(x)$. Sabemos que a área do arco $A F$ é
  $
    x/2
  $
  Analisando o triângulo $D E F$, sua área é de
  $
    tan(x) / 2
  $
  logo, vamos ter que
  $
    sin(x)/2 < x < tan(x)/2   \

    sin(x) < x < tan(x)   \

    sin(x) < x < sin(x) / cos(x)
  $
  dessa forma, vamos ter que
  $
    1 > sin(x) / x > cos(x)
  $
  Assim, tirando o limite em todos, temos que pelo teorema do confronto
  $
    lim_(x->0) sin(x)/x = lim_(x->0) cos(x) = 1
  $
]

Por conta desse limite (e algumas outras contas que não entramos em detalhes), que muitas vezes, utilizamos o próprio ângulo $theta$ como uma aproximação do seu seno ($sin(theta) approx theta$), só que essa aproximação só vale para $theta$ em radianos, em graus ela não vale.

#proposition[
  $
    lim_(n->infinity) (1 + 1/n)^n = e
  $
]<euler-limit>
#proof[
  Antes de partir para a demonstração, saiba que o número de euler é definido como
  $
    e = sum_(k=0)^infinity 1/(k!)
  $
  Então precisamos ver se conseguimos sair de $(1+1/n)^n$ e aplicando o limite chegar em $sum_(k=0)^infinity 1/k!$. Para isso, vamos utilizar do binômio de newton:
  $
    (a+b)^n = sum_(k=0)^n mat(n;k) a^(n-k) b^k
  $
  Aplicando o binômio em $(1+1/n)^n$, temos
  $
    (1+1/n)^n &= sum_(k=0)^n mat(n;k) (1/n)^k     \

    &= sum_(k=0)^n (n!)/((n-k)! k!) dot 1/(n^k)   \

    &= sum_(k=0)^n 1/k! n/n (n-1)/n (n-2)/n ... (n-k+1)/n     \

    &= sum_(k=0)^n 1/k! product_(j=0)^(k-1) (n-j) / n     \

    &= sum_(k=0)^n 1/k! product_(j=0)^(k-1) (1 - j/n)
  $
  Aplicando o limite e utilizando dos @limit-of-sums e @limit-of-multiplication, temos
  $
    lim_(n->infinity) (1 + 1/n)^n = sum_(k=0)^n 1/k! product_(j=0)^(k-1) lim_(n->infinity) (1 - j/n)
  $
  e como podemos ver
  $
    lim_(n->infinity) (1 - j/n) = 1 quad forall j
  $
  logo
  $
    lim_(n->infinity) (1 + 1/n)^n = sum_(k=0)^infinity 1/(k!) = e
  $
]

#proposition[
  $
    lim_(x->0) (a^x - 1) / x = ln(a)
  $
]<limit-of-a-to-x-minux-one-over-x>
#proof[
  Definindo $t = a^x + 1$, temos $a^x = t+1$,logo:
  $
    x ln(a) &= ln(t+1)   \

    x &= ln(t+1) / ln(a)
  $
  fazendo as substuitções, como $x->0$, $a->0$, logo, $t->0$
  $
    lim_(t->0) t / (ln(t+1)/ln(a))    \

    ln(a) dot lim_(t->0)(t / ln(t+1))   \

    ln(a) dot lim_(t->0) (1 / (ln(t+1)/t))    \

    ln(a) dot 1/(lim_(t->0) ln((t+1)^(1/t)))    \

    ln(a) dot 1/(ln(lim_(t->0) (t+1)^(1/t)))
  $
  só que esse último limite é o mesmo da @euler-limit, então
  $
    ln(a) / ln(e) = ln(a)
  $
]

#proposition[
  $
    lim_(x->0) (cos(x) - 1) / x = 0
  $
]<limit-of-cosx-minus-one-over-x>
#proof[
  Multiplicando por $cos(x) + 1$ no numerador e no denominador, temos
  $
    lim_(x->0) (cos(x) - 1) / x &= lim_(x->0) ((cos(x)-1)(cos(x)+1)) / (x(cos(x)+1))   \

    &= lim_(x->0) (sin^2(x)) / (x(cos(x)+1))   \

    &= lim_(x->0) (sin(x)/x) dot lim_(x->0) (sin(x)/(cos(x)+1))   \

    &= 1 dot lim_(x->0) (sin(x)/(cos(x)+1))   \

    &= 1 dot (sin(0)/(cos(0)+1))   \

    &= 1 dot (0/(1+1))   \

    &= 0
  $
]

#pagebreak()

#align(center+horizon)[
  = Derivadas
]

#pagebreak()

== Introdução
Uma coisa muito comum que a gente tem na matemática são retas. Não só retas como suas *inclinações*. Vamos pegar por exemplo a *velocidade* na física. Sabemos que se um corpo, por exemplo, um carinha qualquer, se move com velocidade constante, a gente consegue obter sua velocidade fazendo
$
  V = (Delta S)/(Delta t)
$
que $Delta S$ é *quanto* que o corpo se mexeu e $Delta t$ representa em *quanto tempo* ele percorreu aquela distância. Mas o que eu acho que você pode nunca ter percebido, é que isso é a *inclinação de uma reta*. Se a gente fizer o descolamento do carinha ser uma função de $t$, ou seja, se eu digo qual é o momento $t$ ele vai me informar quanto que meu carinha se mexeu até ali, isso daria algo mais ou menos como esse gráfico aqui:

#figure(
  image("images/A1/distance-over-time.png", width: 60%),
  caption: [Gráfico da função $S(t) = 2 t$]
)

No ensino médio, a gente viu que a inclinação de uma reta é calculada como
$
  (y_0 - y_1)/(x_0 - x_1)
$
e representa *quanto minha função aumenta ou diminui* quando eu ando $x$ em uma unidade. Traduzindo isso para nosso exemplo, essa inclinação indica *quantas unidades de distância* (metro, kilômetro, milha,...) meu carinha anda (para trás ou para frente) quando se passa *uma unidade de tempo* (segundos, horas, etc.). Veja só, isso é *exatamente a definição de velocidade*, ou seja, a velocidade indica a *inclinação da reta* nesse meu gráfico. A mesma coisa acontece em um cenário de *aceleração constante* e quando colocamos um gráfico da *velocidade* em função do *tempo*, de forma que a aceleração é obtida por
$
  a = (Delta V)/(Delta t)
$

Muito legal, que coisa bacana, só que a gente sabe que quando eu to atrasado pro trabalho, eu ando a $100"km"\/"h"$ por hora na avenida, um maluco me fecha e eu sou forçado a freiar, aí eu acelero de novo e começo a xingar o cara, e assim por diante. Ou seja, voltando no meu exemplo, meu deslocamento *não é* uma reta bonitinha, ele seria algo mais ou menos assim:

#figure(
  image("images/A1/distance-over-time-irregular.png", width: 30%),
  caption: [Gráfico da função $S(t) = 2t + 1.5 sin(2t) + 0.5 sin(5t)$ com $t in [0,10]$]
)

Mas aí isso já fica meio difícil né, já que se eu pegar dois pontos quaisquer no gráfico, eles vão começar a dar inclinações diferentes, então como eu sei qual era minha velocidade no instante $t=4$ com certeza? É com esse tipo de cenário que nós conhecemos as *derivadas*

== Definição
A ideia da derivada é que a gente pega um ponto qualquer $a$, pega um outro ponto arbitrário $x$ e vai aproximando $x$ de $a$, de forma que a gente quer saber a inclinação da reta no limite de $x -> a$. Para uma visualização mais intuitiva, você pode acessar a lição no geogebra clicando #link("https://www.geogebra.org/calculator/cgnwszq8", "aqui").

#figure(
  image("images/A1/derivada.png", width: 57%),
  caption: [Gráfico da função $S(t) = 2t + 1.5 sin(2t) + 0.5 sin(5t)$ com um ponto $B = (1.5, S(1.5))$ e um $A=(x,f(x))$ arbitrário]
)<derivada-example>

A ideia é que a gente faça com que o ponto $A=(x,f(x))$ fique cada vez mais próximo do ponto $B=(1.5,f(1.5))$ (nesse nosso exemplo, $a=1.5$). Só que se fôssemos substituir na fórmula da inclinação:
$
  (f(x)-f(a))/(x-a)
$
como estaríamos analisando $x=a$ (porque $x->a$), isso seria indeterminado, e não estaria definido, no entanto, essa inclinação *existe no limite*, e é aí que surge a definição de *derivada*

#definition([Derivada])[
  Seja $f: D -> RR$ com $D subset.eq RR$ e $a in D$, definimos a derivada de $f(x)$ em $a$ como
  $
    (dif f)/(dif x) (a) &= lim_(x->a) (f(x)-f(a))/(x-a)   \

    &= lim_(h->0) (f(a+h) - f(a))/h
  $
  Se o limite existe, dizemos que $f(x)$ é *derivável* em $a$. Também podemos usar a notação $f'(a)$
]<derivative-definition>

#example[
  Seja $f(x) = 1/x$, qual é o valor da derivada de $f$ em um ponto $x=a$? Utilizando da @derivative-definition, temos
  $
    lim_(h->0) 1/h (1/(x+h) - 1/x) = lim_(h->0) (-1)/(x (x+h))
  $
  logo, substituindo $h$ por $0$
  $
    f'(a) = -1/(a^2)
  $
  Então no ponto $x=2$, por exeplo, a inclinação da reta tangente vai ser $-0.25$
]<derivative-of-one-over-x>

#example[
  Seja $f(x) = sin(x)$, qual é o valor da derivada de $f$ em um ponto $x=a$? Utilizando da @derivative-definition e o fato que $sin(a+b) = sin(a) cos(b) + cos(a) sin(b)$, temos
  $
    lim_(h->0) 1/h (sin(a+h) - sin(a)) &= lim_(h->0) 1/h (sin(a) cos(h) + cos(a) sin(h) - sin(a))   \

    &= lim_(h->0) 1/h (sin(a)(cos(h)-1) + cos(a) sin(h))   \

    &= lim_(h->0) sin(a) (cos(h)-1)/h + cos(a) sin(h)/h   \

    &= sin(a) lim_(h->0) (cos(h)-1)/h + cos(a) lim_(h->0) sin(h)/h   \
  $
  Como vimos pela @limit-of-sinx-over-x e @limit-of-cosx-minus-one-over-x, temos
  $
    f'(a) = sin(a) dot 0 + cos(a) dot 1 = cos(a)
  $
]<derivative-of-sinx>

Vale ressaltar que $(dif f) / (dif x)$ é apenas uma notação, não é uma fração, então não podemos fazer operações de frações com ela. Outro ponto interessante de se observar é que, pela definição da derivada ser um limite, temos o seguinte teorema

#theorem[
  Se $f(x)$ é derivável em $a$, então $f(x)$ é contínua em $a$
]
#proof[
  Para $x!=a$ no domínio
  $
    f(x) - f(a) = (f(x)-f(a))/(x-a) (x-a)
  $
  Ambos os fatores tem limite quando $x->a$, o primeiro vai para $f'(a)$, pois $f$ é derivável e o segundo tende a $0$. Pelo @limit-of-multiplication
  $
    lim_(x->a) (f(x) - f(a)) = f'(a) dot 0 = 0
  $
  E pelo limite da soma
  $
    lim_(x->a) f(x) = f(a)
  $
  Logo, pelo @limit-of-continuous-function, $f$ é contínua em $a$
]

Só que a recíproca não vale, não é porque a função é contínua que $x$ tem derivada. Um ótimo exemplo é a função:
$
  f(x)=|x|
$
Aqui, a inclinação para valores de $x>0$ é $1$, já para valores $x<0$ é $-1$, ou seja, os limites laterais da inclinação são *diferentes*, logo, pela @lateral-limit-equality-condition, o limite em $x=0$ da inclinação *não existe*.

== Propriedades
Legal, a gente sabe como calcular um limite, mas ficar toda hora aplicando os valores na fórmula pode ser massante. Assim como os limites tinham o @limit-of-continuous-function que permite substituir $x$ por $a$ na função quando calculamos o limite com $x->a$, as derivadas tem algumas propriedades que nos ajudam a calcular elas de forma fácil

Ao contrário das propriedades mostradas para os limites, aqui eu vou enunciar e demonstrar todas as propriedades de uma só vez e depois eu farei uma série de exemplos de derivação com base nos resultados que encontrarmos.

Outro ponto que vale ressaltar é que, mesmo citando todas essas propriedades e demonstrações, a única forma de você ficar bom em derivadas é praticando, então tente pegar o básico e vá fazer muitos exercícios do livro para fixar todas as regras na sua cabeça.

=== Operações Básicas

#proposition([Derivada da Constante])[
  Seja $f: D -> RR$ uma função constante, ou seja, $f(x) = c$ para todo $x in D$, então a derivada de $f$ em qualquer ponto $a in D$ é
  $
    f'(a) = 0
  $
]<derivative-of-constant>
#proof[
  $
    lim_(x->a) (f(x)-f(a))/(x-a) &= lim_(x->a) (c-c)/(x-a)    \

    &= lim_(x->a) 0/(x-a)    \

    &= 0
  $
]

#proposition([Derivada da Soma])[
  Sejam $f, g: D -> RR$ ambas deriváveis em $x=a$ e $a in D$, a função $h(x) = f(x) + g(x)$ é derivável em $a$ e o resultado é
  $
    h'(a) = f'(a) + g'(a)
  $
]<derivative-of-sums>
#proof[
  $
    lim_(x->a) (h(x)-h(a))/(x-a) &= lim_(x->a) (f(x)+g(x)-f(a)-g(a))/(x-a)    \

    &= lim_(x->a) [(f(x)-f(a))/(x-a)+(g(x)-g(a))/(x-a)]    \

    &= lim_(x->a) (f(x)-f(a))/(x-a) + lim_(x->a) (g(x)-g(a))/(x-a)    \

    &= f'(a) + g'(a)
  $
]

#proposition([Derivada de uma Função por um Escalar])[
  Seja $f: D->RR$ e $a in RR$ e $c in RR$, a derivada da função $g(x) = c dot f(x)$ em $a$ é
  $
    g'(a) = c dot f'(a)
  $
]<derivative-of-function-by-real>
#proof[
  $
    lim_(x->a) (g(x)-g(a))/(x-a) &= lim_(x->a) (c f(x) - c f(a))/(x-a)    \

    &= lim_(x->a) c((f(x)-f(a))/(x-a))    \

    &= c dot lim_(x->a) ((f(x)-f(a))/(x-a))    \

    &= c dot f'(a)    \
  $
]

#corollary([Derivada da Diferença])[
  Sejam $f, g: D -> RR$ ambas deriváveis em $x=a$ e $a in D$, a função $h(x) = f(x) - g(x)$ é derivável em $a$ e o resultado é
  $
    h'(a) = f'(a) - g'(a)
  $
]
#proof[
  Chamge $l(x) = -g(x)$, então $h(x) = f(x) + l(x)$ aplicando o @derivative-of-sums, temos
  $
    h'(a) = f'(a) + l'(a)
  $
  e aplicando o @derivative-of-function-by-real em $l$, temos
  $
    l'(a) = -g'(a)
  $
  logo
  $
    h'(a) = f'(a) - g'(a)
  $
]

#proposition([Derivada da Multiplicação])[
  Sejam $f, g: D -> RR$ ambas deriváveis em $x=a$ e $a in D$, a função $h(x) = f(x) dot g(x)$ é derivável em $a$ e o resultado é
  $
    h'(a) = f'(a) dot g(a) + f(a) dot g'(a)
  $
]<derivative-of-multipliactions>
#proof[
  Utilizando da definição com $t->0$, temos
  $
    lim_(t->0) (h(a+t)-h(a))/(t) &= lim_(t->0) (f(a+t)g(a+t) - f(a)g(a))/t    \

    &= lim_(t->0) (f(a+t)g(a+t) - f(a)g(a+t) + f(a)g(a+t) - f(a)g(a))/t     \

    &= lim_(t->0) (g(a+t) dot (f(a+t) - f(a)))/t + lim_(t->0) (f(a) dot (g(a+t)-g(a)))/t    \

    &= lim_(t->0) g(a+t) dot lim_(t->0) (f(a+t)-f(a))/t + f(a) dot lim_(t->0) (g(a+t)-g(a))/t     \

    &= g(a) dot f'(a) + f(a) dot g'(a)
  $
]

=== Regra da Cadeia

#proposition([Regra da Cadeia])[
  Sejam $f, g: D -> RR$ com $f$ derivável em $g(a)$ e $g$ derivável em $x=a$ e $a in D$, a função $h(x) = f(g(x))$ é derivável em $a$ e o resultado é
  $
    h'(a) = f'(g(a)) dot g'(a)
  $
]<chain-rule>
#proof[
  $
    lim_(x->a) (h(x)-h(a))/(x-a) &= lim_(x->a) (f(g(x)) - f(g(a)))/(x-a)
  $
  Multiplicando isso por
  $
    (g(x)-g(a))/(g(x)-g(a)) = 1
  $
  vamos ter que
  $
    lim_(x->a) (h(x)-h(a))/(x-a) &= lim_(x->a) (f(g(x))-f(g(a)))/(g(x)-g(a)) dot (g(x)-g(a))/(x-a)    \

    &= lim_(x->a) (f(g(x))-f(g(a)))/(g(x)-g(a)) dot lim_(x->a) (g(x)-g(a))/(x-a)    \

    &= f'(g(a)) dot g'(a)
  $
]

#corollary([Derivada do Quociente])[
  Sejam $f, g: D -> RR$ ambas deriváveis em $x=a$ e $a in D$, a função $h(x) = f(x) \/ g(x)$ é derivável em $a$ e o resultado é
  $
    h'(a) = (f'(a) dot g(a) - f(a) dot g'(a))/(g(a)^2)
  $
]<derivative-of-quocient>
#proof[
  Pela @derivative-of-multipliactions:
  $
    (f(a)/g(a))' = (f'(a))/g(a) + f(a) dot (1/g(a))'
  $
  Agora precisamos saber quanto é $(1\/g(a))'$. Para isso, considere $l(x) = 1\/x$, então $(1\/g(a))' = (l(g(a))'$, logo, pela @chain-rule e pelo resultado encontrado no @derivative-of-one-over-x
  $
    (1/g(a))' = - (g'(a))/g(a)^2
  $
  Substituindo no que achamos antes
  $
    (f(a)/g(a))' &= (f'(a))/g(a) - f(a) dot (g'(a))/g(a)^2   \

    &= (f'(a) g(a) - g'(a) f(a)) / g(a)^2
  $
]

=== Exponencial
Para conseguirmos provar as derivadas das exponenciais, devemos saber de algumas propriedades. Seja $f(x) = a^x$ para $a>0$ e $a!=1$, temos:
- $f(0) = 1$
- $f(x+t) = f(x) f(t)$
- $f(x) > 0$
- $a>1 => f$ crescente e $a < 1 => f$ decrescente

#proposition[
  Seja $f: D -> RR$ com $f(0)=1$ e $f(a+b)=f(a)f(b)$ para todo $a,b in RR$ e com $f$ sendo derivável em $0$, temos que
  $
    f'(alpha) = f(alpha) dot f'(0)
  $
]
#proof[
  $
    lim_(t->0) (f(alpha+t) - f(alpha))/t &= lim_(t->0) (f(alpha) f(t) - f(alpha))/t     \

    &= lim_(t->0) f(alpha) (f(t) - f(0))/t    \

    &= f(alpha) f'(0)
  $
]

#corollary([Derivada da Exponencial de base Genérica])[
  Se $f(x) = b^x$ com $b>0$ e $b!=1$, então
  $
    f'(a) = b^a dot ln(b)
  $
]<derivative-of-exponential>
#proof[
  Precisamos apenas provar que $f'(0) = ln(b)$. Ou seja, calcular o limite
  $
    lim_(h->0) (b^h - 1)/h
  $
  só que pela @limit-of-a-to-x-minux-one-over-x, já sabemos que isso é igual a $ln(b)$, logo
  $
    f'(a) = b^a dot ln(b)
  $
]

#example[
  Queremos saber a derivada de $e^x$ no ponto $x=a$. Sabemos que $e^x$ é uma exponencial com base $e$, logo, aplicando o @derivative-of-exponential, temos
  $
    (e^a)' = e^a dot ln(e) = e^a
  $
  Logo, para $f(x) = e^x$, temos $f'(x) = f(x)$.
]<derivative-of-e-to-x>

=== Função Inversa

#proposition([Derivada da Função Inversa])[
  Seja $f: D -> RR$ uma função bijetiva com inversa $f^(-1): RR -> D$ e $f$ é derivável em $a$ com $a = f^(-1) (b)$ ($f^(-1)$ contínua em $b$) e $f'(a) != 0$ para algum $b$, então a derivada de $f^(-1) (b)$ é dada por
  $
    (f^(-1)(b))' = 1/(f'(f^(-1)(b)))
  $
]<derivative-of-inverse>
#proof[
  Lembremos que $f(x) = y <=> f^(-1)(y) = x$, então sabemos que para um ponto $a$, temos $f^(-1)(b) = a <=> f(a) = b$. A derivada fica então
  $
    lim_(y->b) (f^(-1)(y)-f^(-1)(b))/(y-b) &= lim_(x->a) (x-a)/(f(x)-f(a))   \

    &= 1/(f'(a))
  $
  mas como estamos derivando em relação a $b$, como $a = f^(-1)(b)$, temos que
  $
    1/(f'(f^(-1)(b)))
  $
]

#example[
  Queremos saber a derivada de $ln(x)$ no ponto $x=a$. Sabemos que $ln(x)$ é a inversa de $e^x$, logo, aplicando o @derivative-of-inverse, temos
  $
    (ln(x))' = 1/(e^(ln(a))) = 1/a
  $
]<derivative-of-ln>

=== Potência

#proposition([Derivada de uma Função Elevado a uma Potência])[
  Seja $f: D->RR$ e $r in RR$ com $f$ derivável em $a$ e $f(a)>0$, então a função $h(x) = f(x)^r$ é derivável e tem derivada em $a$ igual a
  $
    h'(a) = r f(a)^(r-1) f'(a)
  $
]<derivative-of-power>
#proof[
  Como $f$ é derivável em $a$, então é contínua em $a$. Reescrevendo
  $
    f(x)^r = e^(r ln(f(x)))
  $
  Vamos ter que
  $
    (f(x)^r)' &= (e^(r ln(f(x))))'   \

    &= e^(r ln(f(x))) dot (r ln(f(x)))'   \

    &= f(x)^r dot r (ln(f(x)))'   \

    &= f(x)^r dot r (1/f(x) dot f'(x))   \

    &= r f(x)^(r-1) f'(x)
  $
  onde, na sequência de passos, usamos, respectivamente, @derivative-of-e-to-x, @chain-rule e @derivative-of-ln
]

=== Exemplos

#example[
  Queremos saber a derivada de $f(x) = 4x^3 - 2x^2 + 7x - 1$. Para isso, utilizamos do @derivative-of-sums, @derivative-of-power e @derivative-of-constant, temos
  $
    f'(x) = 4 dot 3 x^2 - 2 dot 2 x^1 + 7 dot 1 x^0 - 0 = 12 x^2 - 4 x + 7
  $
]

#example[
  Queremos saber a derivada de $f(x) = (x^2 + 1)(x^3 - x)$. Pela @derivative-of-multipliactions, temos
  $
    f'(x) &= (x^2 + 1)' (x^3 - x) + (x^2 + 1) (x^3 - x)'   \

    &= (2x)(x^3 - x) + (x^2 + 1)(3x^2 - 1)   \

    &= 2 x^4 - 2 x^2 + 3 x^4 + 3 x^2 - x^2 - 1   \

    &= 5 x^4 - 1
  $
]

#example[
  Queremos saber a derivada de $f(x) = (x^3 - 2x)^4$, pela @chain-rule, temos
  $
    f'(x) &= 4 (x^3 - 2x)^3 (x^3 - 2x)'   \

    &= 4 (x^3 - 2x)^3 (3 x^2 - 2)
  $
]

#example[
  Queremos saber a derivada de $f(x) = (x^2 + 1)/(x-1)$, pela @derivative-of-quocient, temos
  $
    f'(x) &= ((x^2 + 1)' (x-1) - (x^2 + 1) (x-1)')/(x-1)^2   \

    &= (2 x (x-1) - (x^2 + 1))/(x-1)^2   \

    &= (2 x^2 - 2 x - x^2 - 1)/(x-1)^2   \

    &= (x^2 - 2 x - 1)/(x-1)^2
  $
]

#example[
  Queremos saber a derivada de $f(x) = 2^(x^2-2x)$, pela @chain-rule e @derivative-of-exponential, temos
  $
    f'(x) &= 2^(x^2-2x) ln(2) (x^2-2x)'   \

    &= 2^(x^2-2x) ln(2) (2 x - 2)
  $
]

#example[
  Queremos saber a derivada de $f(x) = x^2 e^x$, pela @derivative-of-multipliactions e @derivative-of-e-to-x, temos
  $
    f'(x) &= (x^2)' e^x + x^2 (e^x)'   \

    &= 2 x e^x + x^2 e^x   \

    &= e^x (2 x + x^2)
  $
]

#example[
  Queremos saber a derivada de $f(x) = tanh(x)$, onde $tanh(x) = (e^x - e^(-x))/(e^x + e^(-x))$. Pela @derivative-of-quocient, @derivative-of-e-to-x e @chain-rule, temos
  $
    f'(x) &= ((e^x - e^(-x))' (e^x + e^(-x)) - (e^x - e^(-x)) (e^x + e^(-x))')/(e^x + e^(-x))^2   \

    &= ((e^x + e^(-x)) (e^x + e^(-x)) - (e^x - e^(-x)) (e^x - e^(-x)))/(e^x + e^(-x))^2   \

    &= ((e^(2 x) + 2 + e^(-2 x)) - (e^(2 x) - 2 + e^(-2 x)))/(e^x + e^(-x))^2   \

    &= 4/(e^(2 x) + 2 + e^(-2 x))   \

    &=  1 - tanh(x)^2
  $
]

#example[
  Queremos saber a derivada de $f(x) = log_b (x)$, onde $b > 0$ e $b != 1$. Pela @chain-rule e propriedade da mudança de base dos logarítmos, temos
  $
    f'(x) &= (log_b (x))'   \

    &= (ln(x)/ln(b))'   \

    &= 1/ln(b) dot (ln(x))'   \

    &= 1/(x ln(b))
  $
]

#example[
  Queremos saber a derivada de $f(x) = sqrt(x)$. Reescrevendo $sqrt(x) = x^(1/2)$, pela @derivative-of-power, temos
  $
    f'(x) = (1/2) x^(-1/2) = 1/(2 sqrt(x))
  $
]

=== Derivadas Trigonométricas
Nessa seção, vamos continuar com os exemplos de derivadas, mas vamos entrar no campo das derivadas de *algumas* funções trigonométricas. As outras que não citarmos pode ficar como exercício para você.

#example[
  Queremos saber a derivada de $f(x) = cos(x)$. Sabemos que $cos(x) = sin(x + pi/2)$, então pela @chain-rule e @derivative-of-sinx, temos
  $
    f'(x) = (sin(x + pi/2))' = cos(x + pi/2) = -sin(x)
  $
]<derivative-of-cosx>

#example[
  Queremos saber a derivada de $f(x) = tan(x)$. Sabemos que $tan(x) = sin(x)/cos(x)$, então pela @derivative-of-quocient, @derivative-of-sinx e @derivative-of-cosx, temos
  $
    f'(x) &= (sin(x)/cos(x))' =   \
    
    &= (cos(x) cos(x) - sin(x) (-sin(x)))/(cos(x))^2    \
    
    &= (cos^2(x) + sin^2(x))/(cos^2(x))   \
    
    &= 1/(cos^2(x)) = sec^2(x)
  $
]<derivative-of-tanx>

#example[
  Queremos saber a derivada de $f(x) = arctan(x)$. Sabemos que $arctan(x)$ é a inversa de $tan(x)$, então pela @derivative-of-inverse e @derivative-of-tanx, temos
  $
    f'(x) &= 1/(tan(arctan(x)))'    \

    &= 1/(sec^2(arctan(x)))    \

    &= 1/(1 + tan^2(arctan(x)))    \

    &= 1/(1 + x^2)
  $
]

== Derivação Implícita
Nós vimos a derivação de funções explícitas, ou seja, funções que são dadas na forma $y = f(x)$. Mas existem funções que não são dadas dessa forma, e sim na forma *implícita*, ou seja, funções que são dadas na forma $F(x,y) = 0$. Um exemplo clássico é a equação da circunferência unitária:
$
  x^2 + y^2 - 1 = 0
$
Podemos pensar que, se eu tenho um ponto na circunferência, eu consigo traçar uma reta tangente e pegar a inclinação dela pra obter a derivada. Mas como eu não tenho uma função explícita, como eu faço para obter essa derivada? É aí que entra a derivação implícita.

Aqui, a gente assume que $y$ é uma função de $x$, ou seja, $y = f(x)$, só que a gente *não sabe qual é essa função*. Então, a gente vai derivando a equação em relação a $x$, e quando a gente chega em um ponto que tem $y'$, a gente isola o $y'$ e descobre qual é a inclinação da reta tangente naquele ponto.

Vamos pegar o exemplo de uma circunferência de raio $r$ centrada no ponto $(a,b)$. A equação dessa circunferência é
$
  (x-a)^2 + (y-b)^2 = r^2
$

Aplicando a derivada em relação a $x$, temos
$
  2(x-a) + 2(y-b)y' = 0
$
isolando o $y'$, temos
$
  y' = -(x-a)/(y-b)
$

Para uma visualização mais intuitiva, você pode acessar a lição no geogebra clicando #link("https://www.geogebra.org/calculator/tyefpwwt", "aqui"). Para clarear um pouco sobre esse conceito, vamos ver a ele na aplicação de um problema

#problem[
  Um triângulo $Delta P Q R$ está inscrito num semicírculo de diâmetro $30"cm"$ conforme a figura abaixo:

  #figure(
    image("images/A1/circunference-example.png", width: 70%),
  )

  Chamando $overline(P Q) = x$ e $overline(Q R) = y$ e sabendo que o ponto $Q$ varia sobre a circunferência e que o lado $y$ aumenta a uma taxa de $1"cm"\/s$, determine a taxa que a *área* do triângulo $Delta P Q R$ varia quando $overline(Q R) = 12"cm"$.
]

Aqui, sabemos que o triângulo é retângulo, então sua área vai ser dada por
$
  A(t) = (x(t) y(t))/2
$
onde $x$ e $y$ são funções do tempo $t$. Nós temos as seguintes informações:
$
  y(t)=12"cm" wide y'(t)=1"cm"\/s wide x(t)^2 + y(t)^2 = 15^2
$ 
Pela fórmula da área, sua derivada será
$
  (dif A)/(dif t) (t) = (1/2) (x(t) y'(t) + x'(t) y(t))
$
para o momento $t_0$ onde $y(t_0) = 12"cm"$ e $y'(t_0) = 1"cm"\/s$, temos que
$
  (dif A)/(dif t) (t_0) = (1/2) (x(t_0) dot 1 + x'(t_0) dot 12)
$
Para descobrir $x(t_0)$, basta substituir $y(t_0) = 12"cm"$ na equação da circunferência, temos
$
  x(t_0)^2 + 12^2 = 15^2 => x(t_0) = 9"cm"
$
Já para achar a variação de $x'(t_0)$, derivamos a equação da circunferência em relação a $t$:
$
  2x(t)x'(t) + 2y(t)y'(t) = 0
$
Substituindo os valores conhecidos, temos
$
  2(9)(x'(t_0)) + 2(12)(1) = 0 => x'(t_0) = -4/3"cm"\/s
$
Agora, podemos achar a variação da área naquele instante:
$
  (dif A)/(dif t) (t_0) = (1/2) (9 dot 1 + (-4/3) dot 12) = 1/2 (9 - 16) = -7/2"cm"^2\/s
$

== Máximos e Mínimos
Outra utilização muito interessante de derivadas é encontrar os *máximos* e *mínimos* de uma função. Para fixar melhor essa motivação, vejamos o seguinte problema

#problem([O Curral de Luciano])[
  Luciano quer construir um curral para suas ovelhas, e ele tem, no total, $100"m"$ de cerca. Ele quer construir um curral retangular, só que ele quer garantir que o curral tenha o *maior espaço possível* para suas ovelhas (ou seja, a maior área). Qual deve ser o tamanho do curral que ele deve construir?
]<luciano-corrals>

Antes de partirmos para a utilidade das derivadas para resolver esse problema, vamos definir o que são *máximos* e *mínimos* de uma função.

#definition([Máximo Absoluto])[
  Seja $f: D -> RR$, dizemos que $f(c)$ é o valor *máximo absoluto* de $f$ em $D$ quando
  $
    f(c) >= f(x) quad forall x in D
  $
]

#definition([Máximo Relativo])[
  Seja $f: D -> RR$, dizemos que $f(c)$ é o valor *máximo relativo* de $f$ quando:
  $
    exists delta > 0 quad forall x in D quad |x-c| < delta => f(c) >= f(x)
  $
]

#definition([Mínimo Absoluto])[
  Seja $f: D -> RR$, dizemos que $f(c)$ é o valor *mínimo absoluto* de $f$ em $D$ quando
  $
    f(c) <= f(x) quad forall x in D
  $
]

#definition([Mínimo Relativo])[
  Seja $f: D -> RR$, dizemos que $f(c)$ é o valor *mínimo relativo* de $f$ quando:
  $
    exists delta > 0 quad forall x in D quad |x-c| < delta => f(c) <= f(x)
  $
]

Para fixar melhor essas definições, vamos analisar o gráfico da função $f(x) = x^3 - 3x$ com o domínio sendo o intervalo fechado $[-2.5, 3]$

#figure(
  image("images/A1/cubic-with-mins-maxs.png", width: 20%),
  caption: [Gráfico da função $f(x) = x^3 - 3x$ com o domínio sendo o intervalo fechado $[-2.5, 3]$]
)<cubic-with-mins-maxs>

Perceba que no gráfico da @cubic-with-mins-maxs, temos um ponto de *máximo global* em $x=3$ com $f(3)=18$, pois nenhum outro valor da função é maior que $18$. Temos também um ponto de *mínimo global* em $x=-2.5$ com $f(-2.5)=-8.125$, pois nenhum outro valor da função é menor que $-8.125$. Já os pontos de *máximo relativo* e *mínimo relativo* são, respectivamente, $x=-1$ com $f(-1)=2$ e $x=1$ com $f(1)=-2$. Aqui, os pontos são *relativos* pois, por mais que na função existam outros valores maiores/menores que eles, dentro de uma vizinhança, eles são os maiores/menores valores.

Note também que, se traçarmos uma reta tangente nos pontos de máximo e mínimos relativos, ela tem que ficar reta, *paralela ao eixo $x$*. Da uma olhada no ponto $x=-1$, por exemplo. Para os valores antes de $x=-1$, a função tá *crescendo*, ou seja, a derivada é *positiva*, só que para valores depois de $x=-1$, a função tá *decrescendo*, ou seja, a derivada é *negativa*. Logo, no ponto $x=-1$, a derivada tem que ser $0$, porque ela vai sair de valores positivos e ir para negativos. A mesma lógica vale para o ponto de mínimo relativo $x=1$, só que nesse caso, a função vai sair de valores negativos e ir para positivos, logo, a derivada também tem que ser $0$.

#theorem([Teorema de Weierstrass])[
  Seja $f: D -> RR$ uma função contínua em um intervalo fechado $[a,b] subset.eq D$, então $f$ possui *máximo absoluto* e *mínimo absoluto* em $[a,b]$
]<weierstrass-theorem>

Não vamos demonstrar esse teorema, mas a ideia é que, se a função é contínua e ta definida em um *intervalo fechado*, ela *sempre vai ter* um ponto de máximo e um ponto de mínimo *global*. A gente pode não saber onde eles estão, mas a gente sabe que eles existem.

#theorem([Teorema de Fermat])[
  Seja $f: D -> RR$ uma função derivável em um ponto $c in D$. Se $f(c)$ é um ponto de *máximo relativo* ou *mínimo relativo*, então
  $
    f'(c) = 0
  $
]<fermat-theorem>
#proof[
  Suponha que exista $(dif f)/(dif x) (c)$, então
  $
    f'(c) = lim_(h -> 0) (f(c + h) - f(c))/h
  $
  Se $f(c)$ é máximo relativo, então existe $delta > 0$ tal que para todo $x in D$ com $|x-c| < delta$, temos $f(c) >= f(x)$. Fazendo com que $h$ seja positivo e *menor* que $delta$, temos que a seguinte desigualdade vale
  $
    f(c + h) <= f(c)
  $
  Se $h > 0$, então
  $
    (f(c+h)-f(c))/h <= 0
  $
  logo, o limite desse lado, ou seja, o limite lateral direito, é menor ou igual a $0$. Analogamente, se $h < 0$, então
  $
    (f(c+h)-f(c))/h >= 0
  $
  e o limite do lado direito é maior ou igual a $0$. Como os limites laterais são iguais, se um lado é positivo e o outro é negativo, então o limite tem que ser $0$, logo
  $
    f'(c) = 0
  $

  A demonstração para $f(c)$ mínimo relativo é análoga.
]

Com isso em mente, vamos voltar para o @luciano-corrals. Se a gente tem $100$ metros de cerca, e a gente chama uma lateral do curral de $x$, então a outra lateral vai ser $50 - x$, de forma que as quatro laterais vão somar $100$. A área do curral vai ser, então, dada por
$
  A(x) = x(50-x) = 50x-x^2
$
Derivando a função da área, temos
$
  A'(x) = 50 - 2x
$
Se queremos achar o valor que faz com que a derivada seja $0$, colocamos $A'(x) = 0$ e resolvemos
$
  0 = 50 - 2x => x = 25
$
Logo, para eu obter a maior área possível, eu devo construir o curral com $25"m"$ de largura e $50 - 25 = 25"m"$ de comprimento, ou seja, o curral deve ser quadrado.

#theorem([Teorema de Rolle])[
  Seja $f: D -> RR$ uma função contínua em um intervalo fechado $[a,b] subset.eq D$ e derivável em um intervalo aberto $(a,b) subset.eq D$. Se $f(a) = f(b)$, então existe $c in (a,b)$ tal que
  $
    f'(c) = 0
  $
]<rolle-theorem>

O que esse teorema está me dizendo é que, se eu começo a desenhar minha função em $f(a)$, vou desenhando e eu termino em $f(a)$ novamente ($f(a)=f(b)$), então em *algum momento*, vai ter um ponto com derivada igual a $0$. A ideia é que se você começa desenhando pra cima, uma hora você vai ter que desenhar pra baixo pra voltar pro $f(a)$, e nesse exato ponto que você para de subir e começa a descer, a derivada tem que ser $0$. A mesma lógica vale se você começa desenhando pra baixo, uma hora você vai ter que desenhar pra cima pra voltar pro $f(a)$, e nesse exato ponto que você para de descer e começa a subir, a derivada tem que ser $0$.

Esse teorema parece não ter uma utilidade de cara e parece ser bem óbvio, mas ele é o caso particular de um outro teorema!

#problem([O Radar de Trânsito])[
  Uma rodovia tem limite de $100"km"\/"h"$ e duas câmeras separadas por $30"km"$. Um carro passa pela primeira às $14$h$00$ e pela segunda às $14$h$15$. Em ambas, o velocímetro marcava $90"km"\/"h"$. O motorista pode ser multado?
]

À primeira vista parece que não, afinal o motorista estava dentro do limite de velocidade em ambas as câmeras. Só que se a gente olha pra velocidade média dele
$
  (30 "km")/(0.25 "h") = 120"km"\/"h"
$
A intuição diz que, para fazer essa média, em algum momento o carro precisou estar a $120"km"\/"h"$ ou mais. Mas como garantir que a velocidade foi exatamente $120"km"\/"h"$ em algum instante, sem ter observado o caminho entre as câmeras?

#theorem([Teorema do Valor Médio])[
  Seja $f: D -> RR$ uma função contínua em um intervalo fechado $[a,b] subset.eq D$ e derivável em um intervalo aberto $(a,b) subset.eq D$. Então existe $c in (a,b)$ tal que
  $
    f'(c) = (f(b)-f(a))/(b-a)
  $
]<mean-value-theorem>

Pelo @mean-value-theorem, no nosso cenário, existe um instante $c$ entre $14$h$00$ e $14$h$15$ tal que a velocidade instantânea do carro foi exatamente a velocidade média, ou seja, $120"km"\/"h"$, logo o motorista *pode* ser multado.

Esse teorema também nos permite provar uma propriedade interessante. Conforme as propriedades que já vimos e as intuições, faz sentido pensar que uma função que tem derivada $0$ em um certo intervalo é *constante* nesse intervalo, mas só ter a intuição não é suficiente para a matemática né?

#corollary[
  Seja $f: D -> RR$ uma função contínua em um intervalo fechado $[a,b] subset.eq D$ e derivável em um intervalo aberto $(a,b) subset.eq D$. Se $f'(x) = 0$ para todo $x in (a,b)$, então $f$ é constante em $[a,b]$
]
#proof[
  Tome qualquer $x in (a,b]$. A função $f$ é contínua em $[a,x]$ e derivável em $(a,x)$. Então o @mean-value-theorem garante que existe $c in (a,x)$ tal que
  $
    f(x) - f(a) = f'(c) (x-a) = 0
  $
  Logo, $f(x) = f(a)$ para todo $x in (a,b]$, ou seja, $f$ é constante em $[a,b]$
]

== Derivadas de $n$-ésima Ordem e Construção de Gráficos
Imagina que você tem uma função qualquer, e você quer entender como ela se comporta (seu gráfico), mas você ta sem internet pra colocar ela num site que faz isso pra você. O que você faz? Como os antigos sabiam os gráficos das funções sem geogebra? As derivadas e os limites *também* podem nos ajudar a entender o comportamento de uma função.

Vamos definir um passo a passo para construir o gráfico de uma função $f: D -> RR$. A primeira coisa que fazemos é entender como nossa função *converge* ou *diverge*, então calculamos
$
  lim_(x->infinity) f(x) quad "e" quad lim_(x->-infinity) f(x)
$
Depois que entendemos se ela converge ou diverge, precisamos saber os pontos que ela cruza o eixo $x$ e o eixo $y$, então calculamos suas *raízes* e o valor de $f(0)$, respectivamente. Depois que a gente sabe onde a função cruza os eixos, a gente pode achar os pontos de máximo e mínimo da função, então calculamos todos os pontos onde
$
  f'(x) = 0
$
Além disso, para dizer se o ponto é de máximo ou de mínimo, analisamos o *sinal* da primeira derivada antes e depois do ponto crítico. Se a primeira derivada muda de *positiva* para *negativa*, o ponto é de máximo, e se muda de *negativa* para *positiva*, o ponto é de mínimo.

Só que para fazer o gráfico ainda falta um ponto muito importante, a minha função é barrigudinha? Ela é pontuda? Para isso precisamos de algumas outras definições.

Até esse momento, a gente tinha uma função e obtia a sua derivada, só que a derivada *também* é uma função, então ela *também* pode ser derivada. A derivada da derivada é chamada de *segunda derivada*, e a segunda derivada também pode ser derivada, e assim por diante. Então, vamos definir o que são as derivadas de $n$-ésima ordem.

#definition([Derivadas de $n$-ésima Ordem])[
  Seja $f: D -> RR$ uma função derivável em $D$. A primeira derivada de $f$ é denotada por $f'$. A segunda derivada de $f$ é denotada por $f'' = (f')'$. A terceira derivada de $f$ é denotada por $f''' = (f'')'$. E assim por diante, a n-ésima derivada de $f$ é denotada por
  $
    (dif f^(n))/(dif x^n)
  $
  onde $n in NN$ e $n >= 1$
]

Precisamos dessa definição pois, para construção de gráficos, vamos utilizar também da *segunda derivada* da função. Precisamos disso pois as raízes da segunda derivada nos dizem onde estão os *pontos de inflexão*

#definition([Ponto de Inflexão])[
  Seja $f: D -> RR$ uma função derivável em $D$. Dizemos que $f(c)$ é um ponto de inflexão da função $f$ quando
  $
    f''(c) = 0
  $
]

O ponto de inflexão nos fala *quando* a *concavidade* da função muda. Analise novamente a @cubic-with-mins-maxs, por exemplo. Do ponto $x=0$ para trás, a função é *côncava para baixo*, ela fica parecendo esse símbolo aqui $inter$. Enquanto do ponto $x=0$ para frente, a função é *côncava para cima*, ela fica parecendo esse símbolo aqui $union$. O ponto $x=0$ é o ponto de inflexão da função, pois é o ponto onde a concavidade muda. Vamos pegar a segunda derivada de $f(x)=x^3-3x$ e mostrar isso
$
  f'(x) = 3x^2 - 3    \

  f''(x) = 6x   \

  => f''(x) = 0 <=> x = 0
$

Outro ponto importante é o *sinal* da segunda derivada. Quando ela é $0$, fala que a concavidade da função muda, mas ela ser *positiva* ou *negativa* também fala *qual o tipo de concavidade* que a função tem. Se a segunda derivada é *positiva*, a função é côncava para cima, e se a segunda derivada é *negativa*, a função é côncava para baixo. No exemplo anterior, perceba que $f''(x) > 0$ para $x > 0$ e $f''(x) < 0$ para $x < 0$ e exatamente em $x<0$ ela é côncava para baixo e em $x>0$ ela é côncava para cima.

Para fixar melhor esse ponto, vamos construir juntos o gráfico da seguinte função
$
  f(x) = e^(-x^2)
$
O primeiro ponto é ver se nossa função converge ou diverge. Para isso, vamos calcular os limites
$
  lim_(x->infinity) e^(-x^2) = 0 quad "e" quad lim_(x->-infinity) e^(-x^2) = 0
$
ou seja, nossa função vai se aproximar de $0$ quando $x$ tende para $infinity$ ou $-infinity$. O próximo passo é saber os locais que essa função cruza os eixos $x$ e $y$. Para o eixo $y$, basta calcular $f(0)$, temos
$
  f(0) = e^(-0^2) = e^0 = 1
$
Só que essa função não tem raíz, ou seja, $exists.not x in RR: f(x) = 0$, então ela *nunca cruza* o eixo $x$. Agora, vamos achar os pontos de máximo e mínimo da função, para isso, vamos derivar a função
$
  f'(x) = (e^(-x^2))' = e^(-x^2) (-2x) = -2x e^(-x^2)   \

  => f(x) = 0 <=> -2x e^(-x^2) = 0 <=> x = 0
$
Logo, o único ponto crítico que vamos ter é $x=0$. Mas ele é máximo ou mínimo? Para descobrir, veja que $e^(-x^2)$ é sempre positiva, então o que dita o sinal é $-2x$. Para valores de $x < 0$, $-2x > 0$, então a primeira derivada é positiva, e para valores de $x > 0$, $-2x < 0$, então a primeira derivada é negativa. Portanto, o ponto $x=0$ é um ponto de *máximo*.

Agora precisamos entender a concavidade da função. Calculando a segunda derivada:
$
  f''(x) = (-2x e^(-x^2))' = -2 e^(-x^2) + 4x^2 e^(-x^2) = (4x^2 - 2) e^(-x^2)   \
$
E para os pontos de inflexão
$
  f''(x) = 0 <=> (4x^2 - 2) e^(-x^2) = 0 <=> x = -sqrt(2)/2 quad "ou" quad x = sqrt(2)/2
$
E analisando o sinal da segunda derivada, temos que para os valores de $x < -sqrt(2)/2$ e $x > sqrt(2)/2$, a segunda derivada é *positiva*, então a função é côncava para cima, e para os valores de $-sqrt(2)/2 < x < sqrt(2)/2$, a segunda derivada é *negativa*, então a função é côncava para baixo. Com isso, conseguimos construir o gráfico da função $f(x) = e^(-x^2)$. Infelizmente, nesse documento, não consigo fazer um desenho ao-vivo, mas podemos ver o gráfico da função e comparar com as propriedades que encontramos

#figure(
  image("images/A1/ex2.png", width: 100%),
  caption: [Gráfico de $f(x) = e^(-x^2)$ onde os pontos azul e verde são $(-sqrt(2)/2, f(-sqrt(2)/2))$ e $(sqrt(2)/2, f(sqrt(2)/2))$ respectivamente]
)

Note como o gráfico segue todas as propriedades que descrevemos. Converge no limite de $x$ tendendo a $infinity$ e $-infinity$, cruza o eixo $y$ em $1$, não cruza o eixo $x$, tem um ponto de máximo em $(0,1)$ e pontos de inflexão em $(-sqrt(2)/2, f(-sqrt(2)/2))$ e $(sqrt(2)/2, f(sqrt(2)/2))$, onde de $x<-sqrt(2)/2$ e $x>sqrt(2)/2$ a função é côncava para cima, e de $-sqrt(2)/2 < x < sqrt(2)/2$ a função é côncava para baixo.
