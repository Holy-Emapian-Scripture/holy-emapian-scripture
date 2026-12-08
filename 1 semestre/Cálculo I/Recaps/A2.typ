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
    Revisão para A2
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
  = Integrais como Somas de Riemann
]

#pagebreak()

== Introdução
Imagina que eu tenho um carinha chamado Luciano andando de bicicleta e ele ta se movendo com uma aceleração constante $a$ (o valor de $a$ não importa muito). Então essa aceleração me diz que, a cada instante de tempo $t$, a velocidade vai aumentar em $a$ unidades. Supondo que estamos trabalhando com metros e segundos, a velocidade do meu carinha seria dada por
$
  v(t) = v_0 + a t
$
onde $v_0$ é a velocidade inicial da bicicleta. Da pra perceber que essa função é uma *reta*. Vamos supor que Luciano começou seu trajeto com velocidade $v_0 = 0$ e que ele está acelerando a $a = 1"m"\/"s"^2$. Então a função da velocidade dele é
$
  v(t) = t
$
Vamos supor também que, até agora, se passaram $t=2$ segundos. Dado essas informações, será que tem como eu saber qual a distância percorrida pelo Luciano? Dado que a velocidade dele no instante $t=2$ é $v(2) = 2$ e a distância percorrida é dada por
$
  s(t) = 1/2 a t^2 + v_0 t
$
Então a distância percorrida pelo Luciano é
$
  s(2) = 1/2 * 1 * 2^2 + 0 * 2 = 2
$

Porém, perceba uma coisa, analisando o gráfico da função:

#figure(
  image("images/A2/velocity-graph.png"),
  caption: [Gráfico da função $v(t) = t$]
)

Se pegarmos o triângulo formado pelos pontos $(0, 0)$, $(2, 0)$ e $(2, 2)$, a área desse triângulo é dada por
$
  A = 1/2 * "base" * "altura" = 1/2 * 2 * 2 = 2
$
que é exatamente a distância percorrida pelo Luciano. Ué, mas o que isso tem a ver com o cálculo da distância percorrida? Isso daí é só coinciência ué. Na verdade não, perceba que a base do triângulo é $t$, enquanto a altura vai ser $a dot t$, e se multiplicarmos e dividirmos por $2$, teremos
$
  A = 1/2 a t^2
$
que é *exatamente* a fórmula da distância percorrida. Isso *não é uma coincidência*, pois conseguimos encontrar a distância percorrida por Luciano analisando a *área* que o gráfico de sua velocidade forma. Mas achar a área em baixo de um triângulo é muito fácil, e se o gráfico da velocidade for isso aqui?

#figure(
  image("images/A2/velocity-graph-2.png", width: 70%),
  caption: [Gráfico da função $v(t) = 3 + 2 dot sin(t) + cos(3 t)$]
)<velocity-graph-2>

Como que faz pra calcular a área em baixo desse troço? É com essa motivação que começamos o estudo de *integrais*.

== Soma de Riemann
Cara, achar a área em baixo parece muito difícil, então que tal a gente tentar aproximar essa área com figuras que a gente consegue saber a área fácil? Ainda analisando a @velocity-graph-2, que tal a gente fazer vários retângulos nos pontos $x in {0,2,4,6,8,10}$? Fica algo mais ou menos assim:

#figure(
  image("images/A2/velocity-graph-2-with-rectangles-5.png", width: 80%),
  caption: [Gráfico da função $v(t) = 3 + 2 dot sin(t) + cos(3 t)$ com retângulos nos pontos $x in {0,2,4,6,8,10}$]
)

Se a gente soma as áreas desses retângulos, a gente consegue uma aproximação da área em baixo do gráfico. Só que com essa quantidade de retângulos, a aproximação é uma porcaria, então a gente pode aumentar o número de retângulos, que tal uns $100$?

#figure(
  image("images/A2/velocity-graph-2-with-rectangles-100.png", width: 80%),
  caption: [Gráfico da função $v(t) = 3 + 2 dot sin(t) + cos(3 t)$ com $100$ retângulos para aproximação da área]
)

Da pra ver que a aproximação vai ser *bem melhor*. Essa ideia de aproximar a área com base em pequenos retângulos e somar eles é o que chamamos de *soma de riemann*, só que quanto mais retângulos adicionamos, melhor é a aproximação. Aplicando então um limite com o número de retângulos indo para infinito, conseguimos o número *exato* da área em baixo do gráfico.

#definition("Soma de Riemann")[
  Dado uma função $f(x)$ definida em um intervalo $[a,b]$, a área em baixo do gráfico da função é dada por
  $
    A = lim_(n->infinity) sum_(i=0)^n f(x_i) Delta x_i = integral_a^b f(x) dif x
  $
  onde $Delta x_i = x_(i+1) - x_i$ é a base do retângulo e $f(x_i)$ é a sua altura.
]<riemann-sum>

Nesse nosso exemplo, estamos criando vários retângulos de *mesma largura*, então $Delta x_i$ seria o mesmo para todos os retângulos e teria essa forma:
$
  Delta x = (b - a) / n
$
Só que não necessariamente os retângulos precisam ter a mesma largura.

Para fixar bem o conceito, que tal resolvermos um problema?

#problem[
  Calcule a área em baixo da função $f(x) = x^2$ no intervalo $[0,1]$
]

Primeiro encontramos a base dos retângulos. Aqui vamos assumir que eles tem base igual, então temos
$
  Delta x = (1 - 0) / n = 1/n
$
Substituindo na soma, temos
$
  A = lim_(n->infinity) sum_(i=0)^n f(x_i) 1/n
$
Temos também que, como a largura do retângulo é $1/n$, então o ponto $x_i$ vai ser dado por
$
  x_i = (i)/n
$
pois eu vou começar em $0$, depois vou para $1/n$, $2/n$, $3/n$, e assim por diante, até $n/n = 1$. Então substituindo, temos
$
  A &= lim_(n->infinity) sum_(i=0)^n f((i)/n) 1/n   \

  &= lim_(n->infinity) sum_(i=0)^n ((i)/n)^2 1/n   \

  &= lim_(n->infinity) sum_(i=0)^n (i)^2 / n^3   \

  &= lim_(n->infinity) 1/n^3 sum_(i=0)^n (i)^2   \
$
Sabemos que $sum_(j=1)^n j^2 = (n(n+1)(2n+1))/6$, então
$
  A &= lim_(n->infinity) 1/n^3 (n(n+1)(2n+1))/6   \

  &= 1/6 lim_(n->infinity) (n(n+1)(2n+1))/n^3   \

  &= 1/6 lim_(n->infinity) (2n^2 + 3n + 1)/n^2   \

  &= 1/6 lim_(n->infinity) (2 + 3/n + 1/n^2)   \

  &= 2/6 = 1/3
$

== Comportamento e Propriedades
Rapaz, calcular em baixo do gráfico da certo pra função em cima do eixo $x$, mas e pra função com valor negativo? Como é que fica? Para funções com valores negativos, ele calcula a área *sobre* a curva até o eixo $x$ e retorna um valor negativo. Pegue por exemplo a @negative-function. As áreas em azul representam a área sobre os trechos $x in [-1,1]$ e $x in [3,3.5]$ e a área em verde o trecho $x in [1,3]$. Nomeando cada área como $A_1$, $A_2$ e $A_3$, respectivamente, a soma de riemann (integral) que vimos na @riemann-sum nos retornaria:
$
  integral_a^b f(x) dif x = lim_(n->infinity) sum_(i=0)^n f(x_i) Delta x_i = A_1 + A_3 - A_2
$

Ou seja, ele considera como se área fosse _"negativa"_ e subtrai seu valor do total. Outra dúvida que pode surgir é: _"Quando que eu posso ou não posso integrar uma função?"_, e existe um teorema próprio para responder essa pergunta.

#figure(
  image("images/A2/negative-function.png", width: 40%),
  caption: [Gráfico da função $f(x) = (x+1)(x-1)(x-3)$]
)<negative-function>

#theorem([Integrabilidade de uma função])[
  Seja $f: [a, b] -> RR$ limitada. Se o conjunto dos pontos de descontinuidade de $f$ é finito ou enumerável, então $f$ é integrável em $[a, b]$.
]

Pegue por exemplo a função $f(x) = 1\/x$ no intervalo $[-1,1]$. Ela *não é limitada*, pois $lim_(x->0^+) f(x) = +infinity$ e $lim_(x->0^-) f(x) = -infinity$. Por tanto, ela não é integrável nesse intervalo. A ideia é que, se você tentar fazer a soma dos retângulos, você vai ter que fazer retângulos com altura infinita, o que não faz sentido. Por outro lado, a função $f(x) = 1\/x$ no intervalo $[1,2]$ é limitada e contínua, então ela é integrável nesse intervalo.

Agora vamos ver a função
$
  f(x) = cases(
    1 "se" x in QQ,
    0 "se" x in.not QQ
  ) quad x in [0,1]
$
essa função possui um conjunto *não enumerável* de descontinuidades (não vamos entrar em detalhes de como mostrar isso, mas é verdade), então ela não é integrável no intervalo $[0,1]$. A intuição é que, em qualquer intervalo que você escolher, vai existir infinitos pontos racionais e irracionais, e por conta das descontinuidades, você não consegue fazer retângulos com um tamanho fixo, porque a descontinuidade vai te _"impedir"_ de fazer isso.

As integrais também tem propriedades que podemos usar pra simplificar nossas vidas na hora de calcular elas.

#proposition[
  $
    integral_a^b f(x) dif x = - integral_b^a f(x) dif x
  $
]

#proposition[
  $
    integral_a^a f(x) dif x = 0
  $
]

#proposition[
  $
    integral_a^b c dif x = c(b-a) quad c in RR
  $
]

#proposition[
  $
    integral_a^b [f(x) plus.minus g(x)] dif x = integral_a^b f(x) dif x plus.minus integral_a^b g(x) dif x
  $
]

#proposition[
  $
    integral_a^b c f(x) dif x = c integral_a^b f(x) dif x quad c in RR
  $
]

#proposition[
  $
    integral_a^c f(x) dif x + integral_c^b f(x) dif x = integral_a^b f(x) dif x quad c in [a,b]
  $
]

#proposition[
  Dada uma função $f: [a, b] -> RR$, e $m$ é o valor mínimo de $f$ em $[a, b]$ e $M$ é o valor máximo de $f$ em $[a, b]$, então
  $
    m(b-a) <= integral_a^b f(x) dif x <= M(b-a)
  $
]<min-max-integral-comparison>

#pagebreak()

#align(center+horizon)[
  = Teorema Fundamental do Cálculo
]

#pagebreak()

== Introdução
Quando a gente tava analisando a função de aceleração do Luciano, a gente viu que a área em baixo do gráfico da velocidade nos dava a distância percorrida. Mas perai, a gente tinha visto que a derivada da função da distância percorrida dava a velocidade, e a integral da velocidade da a distância percorrida... Isso parece ter alguma relação, e de fato tem! É essa relação que o *teorema fundamental do cálculo* nos mostra. Mas antes de falar sobre o teorema, precisamos enunciar outro que será utilizado em sua demonstração.

== Teorema do Valor Médio para Integrais
O que esse teorema diz, intuitivamente, é que, dentro do intervalo $[a,b]$, tem um valor $c$ que faz com que o retângulo formado pela base $b-a$ e altura $f(c)$ tenha a mesma área que a área em baixo do gráfico da função.

#figure(
  image("images/A2/mean-value-theorem-for-integrals.png", width: 30%),
  caption: [Gráfico da função $f(x)=x^2$ com $x in [0,3]$. O retângulo formado pela base $[0,3]$ e altura $f(sqrt(3))=3$ tem mesma área que a área em baixo do gráfico da função.]
)

#theorem([Teorema do Valor Médio para Integrais])[
  Seja $f: [a, b] -> RR$ contínua. Então existe um ponto $c in [a, b]$ tal que
  $
    integral_a^b f(x) dif x = f(c)(b-a)
  $
]<mean-value-theorem-for-integrals>
#proof[
  Como $f$ é contínua em $[a,b]$, o Teorema de Weierstrass garante que $f$ possui máximo e mínimo global em $[a,b]$ (vimos isso na A1). Seja $m$ o valor mínimo e $M$ o valor máximo de $f$ em $[a,b]$, pela @min-max-integral-comparison, temos
  $
    m(b-a) <= integral_a^b f(x) dif x <= M(b-a)
  $
  dividindo por $b-a>0$, temos
  $
    m <= (1/(b-a)) integral_a^b f(x) dif x <= M
  $
  Sejam $x_m$ e $x_M$ os pontos tais que $f(x_m) = m$ e $f(x_M) = M$. Pelo TVI, existe um ponto $c in [x_m, x_M] subset.eq [a,b]$ tal que
  $
    f(c) = (1/(b-a)) integral_a^b f(x) dif x
  $
]

== Teorema Fundamental do Cálculo

#theorem([Teorema Fundamental do Cálculo])[
  Se $f: [a,b] -> RR$ é contínua e
  $
    F(x) = integral_a^x f(t) dif t
  $
  então $F$ é derivável em $[a,b]$ e $F'(x) = f(x)$

  Além disso, se $G$ é uma primitiva de $f$, isto é, $G'(x) = f(x)$, então
  $
    integral_a^b f(x) dif x = G(b) - G(a)
  $
]<fundamental-theorem-of-calculus>
#proof[
  Para a primeira parte, tome $h > 0$ pequeno. Temos então que
  $
    F(x + h) - F(x) = integral_a^(x+h) f(t) dif t - integral_a^x f(t) dif t = integral_x^(x+h) f(t) dif t
  $
  pelo @mean-value-theorem-for-integrals, existe um ponto $c in [x, x+h]$ tal que
  $
    integral_x^(x+h) f(t) dif t = f(c) h
  $
  logo, temos que
  $
    f(c) = (F(x + h) - F(x)) / h
  $
  como $x <= c <= x+h$, quando $h->0^+$, temos que $c->x$, e como $f$ é contínua, $f(c)->f(x)$. O caso $h<0$ é análogo. Portanto
  $
    F'(x) = f(x)
  $

  Para a segunda parte, tomando a mesma $F$ da primeira parte, temos que $(F - G)' = f - f = 0$ em $[a,b]$ e $F-G$ é contínua em $[a,b]$. Pelo valor médio (da derivada), uma função com derivada nula em um intervalo é constante, logo
  $
    F(x) = G(x) + C quad x in [a,b]
  $
  para alguma constante $C$. Como $F(a) = 0$, temos que $C = - G(a)$, dessa forma
  $
    integral_a^b f(x) dif x = F(b) = G(b) - G(a)
  $
]

Nós também utilizamosa seguinte notação
$
  integral_a^b f(x) dif x = lr([G(x)]_a^b) = G(b) - G(a)
$

#example[
  Vamos voltar ao exemplo do Luciano. A função da velocidade dele é $v(t) = v_0 + a t$. Dessa forma, a função da distância percorrida seria
  $
    s(t) = integral_0^t v(t) dif t = integral_0^t (v_0 + a t) dif t = v_0 t + 1/2 a t^2 + C
  $
  Pois, se a gente deriva essa função, a gente volta exatamente para a função da velocidade.
]

#example[
  Antes, nós calculamos a área em baixo da função $f(x) = x^2$ no intervalo $[0,1]$ usando a soma de Riemann. Agora vamos fazer o mesmo usando o teorema fundamental do cálculo. A primitiva de $f(x) = x^2$ é $F(x) = 1/3 x^3$, logo
  $
    integral_0^1 f(x) dif x = F(1) - F(0) = 1/3 - 0 = 1/3
  $
  exatamente o resultado que encontramos anteriormente com a soma de Riemann.
]

== Antiderivada
Você também vai ler em materiais didáticos que a integral é chamada de *antiderivada*. Mas por que antiderivada e não inversa da derivada? Acontece que para uma função ter inversa, ela precisa ser *bijetiva*, só que as seguintes funções:
$
  x^2 - 3   \
  x^2 + 5   \
  x^2 + 100
$
todas tem a *mesma* derivada. Por conta disso, a integral não é considerada como a inversa da derivada, mas sim como uma antiderivada, pois ela "desfaz" a operação da derivada, mas não é única. Por conta disso, quando você calcula uma integral indefinida, você precisa adicionar uma constante $C$ no final do resultado.

Por conta disso, também definimos a integral como uma operação que recebe uma função e retorna sua *primitiva*

#definition([Integral Indefinida])[
  A integral indefinida de uma função $f$ é a função $F$ tal que $F' = f$. A integral indefinida é denotada por
  $
    integral f(x) dif x = F(x) + C
  $
]<indefinite-integral>

Anteriormente, quando falavamos de uma área em baixo de um gráfico (com limites $a$ e $b$), estávamos falando de *integrais definidas*, denotadas por
$
  integral_a^b f(x) dif x
$

#pagebreak()

#align(center+horizon)[
  = Técnicas de Integração
]

#pagebreak()

== Introdução
Até agora, tudo está muito legal, mas e se eu te pedisse pra achar a integral dessa função aqui
$
  f(x) = x e^x
$
tu consegue resolver de cabeça? Achar a derivada de $x^2$ é sunshine and rainbows, mas achar a integral de $x e^x$ não é tão simples assim. Por conta disso, existem algumas técnicas que podemos usar para facilitar o cálculo de integrais.

Vale ressaltar que, assim como na seção sobre métodos de derivação, para fixar todos esses métodos, você necessita de *prática* e muitas *tentativas e erros*. Então utilize esse resumo para estudar, mas sente a bunda na cadeira e pratique até suas mãos ficarem doloridas.

== Integração por Substituição<integration-by-substitution-section>
Consiste em aplicarmos uma substituição de variável para simplificar a integral. Se lembrarmos da regra da cadeia:
$
  dif / (dif x) (g(f(x))) = (dif g) / (dif f) dot (dif f) / (dif x)
$
se aplicarmos a integral em ambos os lados, temos
$
  integral (dif / (dif x) (g(f(x)))) dif x = integral ((dif g) / (dif f) dot (dif f) / (dif x)) dif x
$
Nomeando $u = f(x)$, temos que $dif u = f'(x) dif x$, logo
$
  integral ((dif g) / (dif f) dot (dif f) / (dif x)) dif x = integral ((dif g) / (dif u)) dif u
$

#example[
  Vamos calcular a integral
  $
    integral 2 x sin(x^2) dif x
  $
  Sabemos que a derivada de $x^2$ é $2x$, então me parece plausível utilizar de substituição. Tomando $u = x^2$, temos que $dif u = 2x dif x$, logo
  $
    integral 2 x sin(x^2) dif x = integral sin(u) dif u = - cos(u) + C = - cos(x^2) + C
  $
  Derivando $cos(x^2) + C$ para verificar, temos
  $
    dif / (dif x) (- cos(x^2) + C) = sin(x^2) dot (x^2)' = sin(x^2) dot 2x
  $
]

Mas tem algo cheirando estranho. Na A1, comentamos que $(dif f)/(dif x)$ é uma *notação* e não uma *fração*, então por que diabos a gente fez manipulações nela como se ela fosse uma fração? Antes disso, vamos enunciar o teorema que justifica a técnica de substituição.

#theorem([Substituição])[
  Seja $g: [alpha, beta] -> RR$ com derivada contínua e seja $f$ contínua em um intervalo $I$ que contém a imagem de $g$, então
  $
    integral_(g(alpha))^(g(beta)) f(u) dif u = integral_alpha^beta f(g(x)) g'(x) dif x
  $
]<integration-by-substitution>
#proof[
  Como $f$ é contínua em $I$, pelo @fundamental-theorem-of-calculus, ela tem uma primitiva $F$ em $I$. Pela regra da cadeia, temos que
  $
    (F compose g)'(x) = F'(g(x)) g'(x) = f(g(x)) g'(x)
  $
  que é contínua. Aplicando a segunda parte do @fundamental-theorem-of-calculus em $F compose g$, temos
  $
    integral_alpha^beta f(g(x)) g'(x) dif x = F(g(beta)) - F(g(alpha)) = integral_(g(alpha))^(g(beta)) f(u) dif u
  $
]

Certo, o teorema mostra o porquê a substituição funciona, mas ainda não justifica o porquê de manipularmos a notação $(dif f)/(dif x)$ como se fosse uma fração. Inclusive, durante a demonstração, nem existe resquício desse tipo de manipulação. Para entender melhor isso, vamos utilizar de um exemplo. Vamos supor que temos
$
  (dif y)/(dif x) = f(x) g(y)
$
E queremos resolver essa equação diferencial. Podemos manipular a notação da seguinte forma:
$
  1 / g(y) (dif y)/(dif x) = f(x)
$
Só que aqui, não podemos manipular como fração. Que tal aplicarmos a derivada com relação a $x$ em ambos os lados da equação? Temos então
$
  integral 1 / g(y) (dif y)/(dif x) dif x = integral f(x) dif x
$
É tentador cortar os $dif x$, só que aí voltamos na questão inicial de manipular como fração e *não podemos fazer isso*. Só que se a seguinte propriedade fosse verdadeira:
$
  integral h(y) (dif y)/(dif x) dif x = integral h(y) dif y
$
então essa "manipulação" meio que seria válida. Seria mais uma ferramenta mnemônica do que uma manipulação verdadeira. Vamos então pegar o lado direiot da igualdade e tirar a derivada
$
  dif / (dif x) (integral h(y) dif y)
$
se chamarmos toda essa integral de $u$, ou seja, $u = integral h(y) dif y$, então, pela regra da cadeia, teríamos que
$
  (dif u)/(dif x) &= (dif u)/(dif y) dot (dif y)/(dif x)    \

  &= dif / (dif y) (integral h(y) dif y) dot (dif y)/(dif x)    \
$
Só que pelo @fundamental-theorem-of-calculus[!], o trecho $dif / (dif y) (integral h(y) dif y)$ é igual a $h(y)$, então:
$
  dif / (dif x) (integral h(y) dif y) = h(y) dot (dif y)/(dif x)
$
Então se integrarmos ambos os lados com relação a $x$, temos que
$
  integral dif / (dif x) (integral h(y) dif y) dif x &= integral h(y) dot (dif y)/(dif x) dif x   \

  integral h(y) dif y &= integral h(y) dot (dif y)/(dif x) dif x
$
Que é exatamente o que queríamos mostrar. Ou seja, a manipulação da notação $(dif f)/(dif x)$ como se fosse uma fração é *válida*, mas não é uma manipulação verdadeira, e sim uma ferramenta mnemônica (ou seja, que facilita a memorização e o entendimento do processo que acabei de mostrar)

== Integração por Partes

#theorem([Integração por Partes])[
  Sejam $u, v: [a,b] -> RR$ com derivadas contínuas, então
  $
    integral_a^b u(x) v'(x) dif x = [u(x) v(x)]_a^b - integral_a^b u'(x) v(x) dif x
  $
  Utilizando da ferramenta mnemônica de manipular $(dif)/(dif x)$ como fração, também podemos escrever da seguinte forma
  $
    integral u dif v = u dot v - integral v dif u
  $
]<integration-by-parts>
#proof[
  Pela regra do produto, temos que
  $
    (u v)' = u' v = u v'
  $
  que é contínua. Pelo @fundamental-theorem-of-calculus[!], temos que
  $
    [u v]_a^b = integral_a^b u'v dif x + integral_a^b u v' dif x
  $
  onde nós apenas aplicamos a integração em ambos os lados da equação. Passando $integral u' v dif x$ para o outro lado, obtemos
  $
    integral u v' dif x = u v - integral v u' dif x
  $
]

A ideia da integração por partes é que nós identificamos um fator que parece ser bem fácil de se integrar, e outro que parece bem fácil de se derivar, então aplicamos a fórmula que apresentamos.

#example[
  Vamos supor que queremos achar o resultado da seguinte integral
  $
    integral_0^pi x sin(x) dif x
  $
  Analisando as duas funções que compõem a integral, ambas são fáceis de derivar e integrar, mas percebam que $x$ é bem mais fácil de se derivar (já que a derivada é $1$), e a integral de $sin(x)$ é $-cos(x)$. Então escolhendo $u(x) = x$ e $v'(x) = sin(x)$, temos que
  $
    integral_0^pi x sin(x) dif x &= (- x cos(x))_0^pi - (integral_0^pi -(cos(x)) dif x)    \

    &= (-x cos(x))_0^pi + integral_0^pi cos(x) dif x    \
  $
  O primeiro termo vai ser igual a $-pi cos(pi) + 0 = pi$ e o segundo vai ser $sin(pi) - sin(0) = 0$, logo
  $
    integral_0^pi x sin(x) dif x = pi
  $
]

== Substituição Trigonométrica
Esse método é um *caso especial* do método da substituição. Para entender ele melhor, vamos partir do seguinte problema

#problem([Área da Circunferência])[
  Dado uma circunferência de raio $r in RR$, *qual é a sua área*?

  #figure(
    image("images/A2/circle-area.png", width: 50%),
  )
]

Sabemos que a equação da circunferência de raio $r$ é dada por
$
  x^2 + y^2 = r^2
$
então isolando o $y$ para obter uma equação em função de $x$ para integrar, obtemos
$
  y = plus.minus sqrt(r^2 - x^2)
$
que não é bem uma função, mas duas, uma para a parte superior da circunferência e uma para a parte inferior (indicado pelo $plus.minus$). Então vamos trabalhar com a versão positiva e depois apenas multiplicamos o resultado por $2$. Mas mesmo assim, para achar metade da área, teríamos que fazer a seguinte integral:
$
  A/2 = integral_(-r)^r sqrt(r^2 - x^2) dif x
$
Só que isso ainda é uma integral bem complicada, que tipo de substituição a gente faz aqui? Na verdade a gente utiliza de um truque bem interessante. Analisando a @circle-with-angle, especificamente o ponto $A$, vamos dizer que ele tem valor $(x,y)$ genérico satisfazendo a equação da circunferência. Perceba que ele faz um ângulo $theta$ com o eixo $x$. Utilizando desse ângulo $theta$, coseguimos escrever $x$ e $y$ como
$
  x = r cos(theta)    \

  y = r sin(theta)
$

#figure(
  image("images/A2/circle-area-with-angle.png", width: 50%)
)<circle-with-angle>

Com essa nova forma de escrever $x$, será que conseguimos aplicar a @integration-by-substitution[!] para o resultado da integral que tinhamos antes?
$
  integral_(x=-r)^(x=r) sqrt(r^2 - r^2 cos^2(theta)) dif x
$
Só que como estamos olhando para $theta$, não podemos integrar em função de $x$. Usando da mesma artimanha que vimos na @integration-by-substitution-section, temos que:
$
  dif/(dif theta) x &= dif/(dif theta) (r cos(theta))    \

  dif/(dif theta) x &= -r sin(theta)    \

  dif x &= -r sin(theta) dif theta
$
Além disso, analisando os limites da integral, $x=r$ quando $theta=0$ e $x=-r$ quando $theta=pi$, então a integral passa a ser
$
  integral_(x=-r)^(x=r) sqrt(r^2 - x^2) dif x &= integral_(theta=pi)^(theta=0) sqrt(r^2 - r^2 cos^2(theta)) (-r sin(theta)) dif theta    \

  &= integral_(theta=pi)^(theta=0) r sin(theta) (-r sin(theta)) dif theta     \

  &= -integral_(theta=pi)^(theta=0) r^2 sin^2(theta) dif theta
$
Utilizando do fato que $sin^2 (theta) = (1-cos(2 theta))/2$, vamos ter que
$
  integral_0^pi r^2 sin^2(theta) dif theta &= r^2 lr([theta/2 - (sin(2theta))/4]|)_0^pi     \

  &= (pi r^2)/2
$
Ou seja
$
  A/2 &= (pi r^2)/2    \

  => A &= pi r^2
$

Resumindo, a substituição trigonométrica faz com que nós utilizamos uma função de um ângulo $theta$ para substituir uma função de $x$. Existe uma tabela que utilizamos para facilitar nossa vida nesses casos

#figure(
  table(
    columns: 4,
    align: center+horizon,

    table.header(
      [*Expressão do Integrando*], [*Substituição*], [*Intervalo de $theta$*], [*O que o Integrando vira*]
    ),

    [$sqrt(a^2-x^2)$], [$x = a sin(theta)$ #linebreak() $x = a cos(theta)$], [$theta in [-pi/2, pi/2]$ #linebreak() $theta in [0, pi]$], [$a cos(theta)$ #linebreak() $a sin(theta)$],
    [$sqrt(a^2+x^2)$], [$x = a tan(theta)$], [$theta in (-pi/2, pi/2)$], [$a sec(theta)$ (ou $a^2 sec^2(theta)$)],
    [$sqrt(x^2-a^2)$], [$x = a sec(theta)$], [$[0, pi/2)$ se $x>=a$], [$a tan(theta)$],
  )
)

Para melhorar o entendimento, vamos analisar uma outra integral mais genérica. Vamos supor que queremos saber qual o resultado da seguinte integral primitiva:
$
  integral 1/(1+x^2)^2 dif x
$
Percebemos que aqui, mesmo não tendo a raíz, temos $1 + x^2$ (que se encaixa em $a^2+x^2$). Tomando então $x = tan(theta)$ com $theta in (-pi/2, pi/2)$, então $dif x = sec^2(theta) dif theta$ e $(1+x^2)^2 = sec^2(theta)$, vamos ter então:
$
  integral (sec^2(theta))/(sec^4(theta)) dif theta &= integral cos^2 (theta) dif theta    \

  &= integral (1 + cos(2 theta))/2 dif theta    \

  &= theta / 2 + (sin(theta) cos(theta))/2 + C
$
Agora, para voltar para $x$, usamos que $theta = arctan(x)$. Para achar um valor fechado de $sin(theta) cos(theta)$, vamos usar um truque meio tirado da bunda. Utilizando de um triângulo retângulo com um ângulo $theta$, cateto oposto $x$ e cateto adjacente com valor $1$ e hipotenusa $sqrt(1 + x^2)$, temos que
$
  sin(theta) cos(theta) = x/(sqrt(1+x^2)) 1/(sqrt(1+x^2)) = x/(1+x^2)
$
dessa forma, conseguimos pegar o valor original da integral em função de $theta$ e expressar em função de $x$ como
$
  integral 1/(1+x^2)^2 dif x = 1/2 arctan(x) + x/(2 dot (1+x^2)) + C
$

== Integral por Frações Parciais
A integração por partes consiste de integrar uma função polinomial a partir da soma de pequenas frações. Considere a seguinte função
$
  f(x) = (P(x))/(Q(x))
$
onde $P$ e $Q$ são dois polinômios. Se o grau de $P$ é maior que o grau de $Q$, nós dividimos e expressamos $f(x)$ como
$
  f(x) = S(x) + R(x)/Q(x)
$
Por exemplo tome a seguinte integral:
$
  integral (x^3 + x)/(x - 1) dif x &= integral (x^2 + x + 2 + (2/(x-1))) dif x    \

  &= x^3 / 3 + x^2 / 2 + 2x + 2 ln(|x-1|) + C
$
Mas o que fazemos quando $Q(x)$ tem grau maior? Nessas situações, utilizamos do Teorema Fundamental da Álgebra para fatorar $Q(x)$ como
$
  Q(x) = a product_(i=1)^n (x - x_i)
$
onde $x_i$ é tal que $Q(x_i) = 0$ para todo $i$. Quando fatoramos dessa forma, podemos reescrever a função $f(x)$ da seguinte forma
$
  f(x) = P(x)/(a product_i (x-x_i)) = A / (x-x_1) + B / (x - x_2) + ...
$
E isso nos permite fatorar o polinômio de forma mais fácil, vamos ver alguns exemplos e casos.

*Quando $Q(x)$ não possui raízes repetidas, ou seja, $x_i != x_j$ para todo $i$ e $j$*:
$
  integral (x^2 - 2x + 1)/(2x^3 + 3x^2 - 2x) dif x
$
Aqui, $Q(x)$ pode ser expresso como $x (2x - 1) (x + 2)$, então toda a expressão pode ser escrita como
$
  (x^2 - 2x + 1)/(2x^3 + 3x^2 - 2x) = A / x + B / (2x - 1) + C / (x+2)
$

Multiplicando o numerador de ambos os lados por $Q(x)$ fatorado, temos
$
  x^2 - 2x + 1 &= A(2x-1)(x+2) + B x (x+2) + C x (2x - 1)    \

  <=> x^2 + 2x + 1 &= (2A + B + 2C)x^2 + (3 A + 2 B - C)x - 2A
$

Com essa manipulação, conseguimos o seguinte sistema de equações
$
  cases(
    2 A + B + 2 C = 1,
    3 A + 2 B - C = 2,
    - 2A = -1
  )
$
resolvendo isso, obtemos que $A = 1/2$, $B = 1/5$ e $C = -1/10$. Dessa forma, podemos transformar a nossa integral em
$
  integral (x^2 - 2x + 1)/(2x^3 + 3x^2 - 2x) dif x &= integral (1/(2x) + 1/(10x - 5) - 1/(10x + 20))    \

  &= 1/2 ln|x| + 1/5 ln|2x-1| -1/10 ln|x-2| + C
$

*Quando $Q(x)$ possui raízes repetidas*:
$
  integral 1/(x^2 (x+1)) dif x
$
O fator $x$ aparece duas vezes, ou seja, $Q(x)$ tem duas raízes iguais a $0$. Então temos
$
  1/(x^2(x+1)) = A/x + B/x^2 + C/(x+1)
$
Multiplicando por $x^2 (x+1)$:
$
  1 = A x (x+1) + B(x+1) + C x^2
$
Substituindo por algums valores covenientes, para $x=0$ obtemos que $B = 1$, $x=-1$ obtemos que $C = 1$ e o coeficiente de $x^2$ é $A+C = 0$, logo, $A = -1$. Substituindo na fração original, temos
$
  integral 1/(x^2 (x+1)) dif x &= integral (-1/x + 1/x^2 + 1/(x+1)) dif x     \

  &= -ln|x| - 1/x + ln|x+1| + C
$

*Quando $Q(x)$ possui termos do tipo $(A x + B)/(a x^2 + b x + c)$, ou seja, tem raízes complexas conjugadas*:
$
  integral (2x^2 - x + 4)/(x^3 + 4x) dif x
$
fatorando $Q(x)$, obtemos $x (x^2 + 4)$, então teremos
$
  (2x^2 - x + 4)/(x^3 + 4x) = A/x + (B x + C)/(x^2 + 4)
$
aplicando o mesmo esquema de multiplicar ambos os lados por $x(x^2+4)$, obtemos
$
  2x^2 -x + 4 = A(x^2 + 4) + B x^2 + C x = (A + B)x^2 + C x + 4 A
$
então temos o seguinte sistema:
$
  cases(
      A + B = 2,
      C = -1,
      4 A = 4
  )   \

  => A = 1 quad B = 1 quad C = -1
$
Aplicando os termos, vamos ter a nova integral equivalente:
$
  integral (2x^2 - x + 4)/(x^3 + 4x) dif x &= integral [1/x + (x+1)/(x^2 + 4)] dif x    \

  &= integral 1/x dif x + integral (x+1)/(x^2 + 4) dif x
$

Agora resolvemos cada integral separadamente. A primeira sabemos que é $ln|x|+C$, então analisamos a segunda. Também separamos em duas integrais:
$
  integral (x+1)/(x^2 + 4) dif x = integral x / (x^2 + 4) dif x + integral 1 / (x^2 + 4) dif x
$
A primeira resolvemos aplicando a substituição $u = x^2$, que nos dá
$
  integral x/(x^2 + 4) dif x = 1/2 integral 1/(u+4) dif u
$
e a segunda nos dá
$
  integral 1/(x^2 + 4) dif x = 1/2 arctan(x/2) + C
$
logo, o resultado de nossa integral será
$
  integral (2x^2 - x + 4)/(x^3 + 4x) dif x = ln|x| + 1/2 ln|x^2 + 4| - 1/2 arctan(x/2) + C
$

Ou seja, o termo $(A x + B) / (a x^2 + b x + c)$ dará como resultado uma nova integral que devemos resolver de forma independente.

== Integrais Importantes
Aqui vamos dar uma lista de integrais importantes para facilitar a vida de vocês, mas vale ressaltar que vocês só vão dominar o cálculo de integrais com *muita* prática, tentativas, erros e acertos.

#proposition[
  $
    integral dif u = u + C
  $
]

#proposition[
  $
    integral u^n dif u = (u^(n+1))/(n+1) + C quad n in RR
  $
]

#proposition[
  $
    integral alpha^u dif u = alpha^u / ln(alpha) + C quad alpha in RR
  $
]

#proposition[
  $
    integral 1/u dif u = ln|u| + C
  $
]

#proposition[
  $
    integral e^u dif u = e^u + C
  $
]

#proposition[
  $
    integral sin(u) dif u = - cos(u) + C
  $
]

#proposition[
  $
    integral cos(u) dif u = sin(u) + C
  $
]

#proposition[
  $
    integral sec^2 (u) dif u = tan(u) + C
  $
]

#proposition[
  $
    integral csc^2 (u) dif u = -cot(u) + C
  $
]

#proposition[
  $
    integral sec(u) dot tan(u) dif u = sec(u) + C
  $
]

#proposition[
  $
    integral csc(u) cot(u) dif u = -csc(u) + C
  $
]

#proposition[
  $
    integral 1/(1 + u^2) dif u = arctan(u) + C
  $
]

#proposition[
  $
    integral 1/sqrt(1 - u^2) dif u = arcsin(u) + C
  $
]

#proposition[
  $
    integral 1/(u sqrt(u^2 - 1)) dif u = arccos(u) + C
  $
]

#proposition[
  $
    integral tan(u) dif u = ln|sec(u)| + C
  $
]

#pagebreak()

#align(center+horizon)[
  = Integrais Impróprias
]

#pagebreak()

== Introdução
Voltando ao problema do Luciano, imagine que ele está em movimento, mas sem pedalar. O atrito nas rodas da bicicleta vai freiar ela, mas teoricamente, ela *nunca* vai ter velocidade igual a $0$, só que teoricamente, a distância que ele vai percorrer até teoricamente parar vai convergir, não? É com essa motivação que entramos em *integrais impróprias*

== Definição
Uma integral imprópria é quando um dos limites de integração é $infinity$ ou $-infinity$, seja $f$ uma função contínua e $F$ sua primitiva, a integral imprópria é definida como
$
  integral_(-infinity)^infinity f(x) dif x = lim_(n->infinity) (F(n) - F(-n))
$

Voltando ao exemplo de Luciano, vamos aplicar a definição que acabamos de ver. Definindo que a velocidade de Luciano, a partir do momento de medida $t=0$ é dada por
$
  v(t) = 4 e^(-t) quad t >= 0
$

Queremos medir quanto ele percorreu desde o início da análise $t=0$ até o infinito (pois queremos ver se, mesmo a velocidade não sendo $0$ nunca, a distância vai convergir, ou ele nunca vai parar)
$
  integral_0^infinity 4 e^(-t) dif t &= lr(lim_(n->infinity) (-4 e^(-t))|)_0^n    \

  &= lim_(n->infinity) (-4 e^(-n) + 4 e^0)    \

  &= 0 + 4 = 4 "metros"
$

Então mesmo que Luciano nunca chege na velocidade $0$, a distância que ele percorre após parar converge para exatos $4$ metros.

#pagebreak()

#align(center+horizon)[
  = Aplicações de Integrais
]

#pagebreak()

== Introdução
Nos capítulos passados, vimos algumas utilidades de integrais, mas mascaradas como motivações para mostrar propriedades, métodos de integração, definições, etc. Nessa seção, vamos dar uma aprofundada em algumas aplicações de integrais

== Áreas entre Curvas

#problem[
  Vamos supor que nosso ciclista Luciano foi participar de uma corrida contra sua amiga Ana. Considere $v_L$ a velocidade de Luciano em função do tempo e $v_A$ a velocidade de Ana. Luciano partiu do repousto ($v_L (0) = 0$) e está acelerando com aceleração constante $1"m"\/"s"^2$ e ana ta pedalando a uma velocidade constante de $v_S (t) = 4 "m"\/"s"$. A velocidade de Luciano é dada por
  $
    v_L (t) = t
  $
  Dado esse cenário, no momento $t=0$ até $t=4$ (quando Luciano alcança a mesma velocidade que Ana), quantos metros Ana está à frente de Luciano?
]

Lembra que nós falamos que a integral da velocidade de Luciano nos dá a distância que ele percorreu no intervalo que a gente integrou? Essa análise também é válida para Ana. Com isso em mente, faz sentido pensar que a área entre os dois gráficos será a distância que Luciano está de Ana (ou Ana está de Luciano, dependendo da ordem que a gente subtrai)

#figure(
  image("images/A2/luciano-vs-ana.png"),
  caption: [Área entre $v_L (t) = t$ e $v_S (t) = 4$ de $t in [0,4]$]
)

A área entre duas curvas $f(x)$ e $g(x)$ é dada por
$
  integral f(x) - g(x) dif x
$
trazendo para nosso exemplo, para saber quantos metros Ana está na frente, fazemos
$
  integral_0^4 4 - t dif t &= [4t - t^2 / 2]_0^4   \

  &= 16 - (16)/2 = 8 "m"
$
logo, em $t=4$, Ana está a $8"m"$ de distância de Luciano. Com essa mesma lógica, conseguimos calcular quando Luciano alcança Ana, que seria no momento que essa integral fosse igual a $0$
$
  0 &= 4t - t^2 / 2    \

  0 = 4 - t/2 quad t!=0   \

  t = 8
$
então em $t=8$, Luciano está lado a lado com Ana

== Volume
Conseguimos usar integrais para calcular volumes de sólidos também! Em Cálculo II, vamos ver como calcular o volume de qualquer sólido, mas para alguns sólidos mais regulares, conseguimos utilizar de integrais simples para calcular seu volume.

#figure(
  image("images/A2/barril.png", width: 70%)
)

Par calcular o volume desse sólido, vamos analisar o eixo $x$ (em vermelho). Vamos dividir ele em intervalos de tamanho $Delta x$. Seja $x_i^*$ um ponto arbitrário no intervalo $[x_(i-1),x_i]$ onde $x_i - x_(i-1) = Delta x$. Desenhamos então um cilindro em $x_i^*$

#figure(
  image("images/A2/barril-e-cilindro.png", width: 70%)
)

Definindo $A(x)$ como a área da seção transversal que o ponto $x_i^*$ forma (no exemplo do barril, seria um círculo), podemos aproximar a área do barril somando os volumes dos cilíndros:
$
  sum_(i=1)^n A(x_i^*) Delta x
$
tirando o limite de $n$ ao infinito, obtemos o volume exato do barril e uma *soma de riemman*, logo, teríamos que o volume do barril seria dado por
$
  integral_a^b A(x) dif x
$

Para fixar a ideia, que tal demonstrar qual o volume de uma esfera de raio $r$? Para isso, podemos analisar ela apenas num eixo $x y$, ela vai ficar igual uma circunferência, então precisamos saber, para cada ponto $x$, qual que é a área que a figura naquele ponto $x$ vai ter.

#figure(
  image("images/A2/circle-area.png", width: 45%),
)

É fácil ver que a figura formada será um círculo, mas qual seu raio? Analisando no ponto $(x,y)$, perceba que o raio do círculo será exatamente $y$, então a função que expressa a área será
$
  A(x) = pi (r^2 - x^2)
$
integrando isso de $-r$ até $r$
$
  integral_(-r)^(r) A(x) dif x &= pi integral_(-r)^(r) (r^2 - x^2) dif x    \

  &= pi [x r^2 - x^3/3]_(-r)^r    \

  &= pi [r^3 - r^3 / 3 - (- r^3 + r^3 / 3)]   \

  &= pi[2r^3 - (2r^3)/3] = (4 pi r^3)/3
$
que é exatamente a fórmula que conhecemos para o volume de uma esfera.

== Sólidos de Revolução
Outra coisa interessante que podemos fazer é pegar, por exemplo, o volume de sólidos que são feitos a partir da *rotação* de uma curva. Isso segue a mesma lógica que vimos na seção anterior para calcular volumes, mas nesse caso específico, a função da área é SEMPRE dada por
$
  A(x) = pi f(x)^2
$
porque a gente pega exatamente pega exatamente o ponto $(x,f(x))$ e faz um círculo com ele (rotaciona o gráfico da função), então o raio desse círculo no ponto $x$ é justamente $f(x)$. Vamos pegar o exemplo da função $1\/x$ e calcular o sólido de revolução que ela forma no intervalo $[1,infinity]$. Daria então
$
  integral_1^infinity pi/x^2 dif x
$

#figure(
  image("images/A2/gabriels-horn.png", width: 80%)
)

Esse sólido é chamado de *Trombeta de Gabriel*. Continuando a conta:
$
  integral_1^infinity pi/x^2 dif x &= pi lr(lim_(n->infinity) (-1/x)|)_1^n     \

  &= pi lim_(n->infinity) (1 - 1/n) = pi
$
