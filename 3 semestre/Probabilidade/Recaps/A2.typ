#import "@preview/ctheorems:2.0.0": *
#import thm-state: thm-restate
#import thm-themes.ams: *
#show: thm-rules.with(qed-symbol: $square$)
#import "@preview/lovelace:0.3.0": *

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

// #let theorem = thmbox("theorem", "Teorema")
// #let corollary = thmplain(
//   "corollary",
//   "Corolário",
//   base: "theorem",
//   titlefmt: strong
// )
// #let definition = thmbox("definition", "Definição", inset: (x: 1.2em, top: 1em))
// #let example = thmplain("example", "Exemplo").with(numbering: none)
// #let proof = thmproof("proof", "Demonstração")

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


// ============================ PRIMEIRA PÁGINA =============================
#align(center + top)[
  FGV EMAp

  João Pedro Jerônimo
]

#align(horizon + center)[
  #text(17pt)[
    Probabilidade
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

// ============================ PÁGINAS POSTERIORES =========================
#outline(title: "Conteúdo")

#pagebreak()

#align(center+horizon)[
  = Variáveis Aleatórias Contínuas
]

#pagebreak()

== O Problema da abordagem Discreta
Até o momento, vimos as variáveis discretas, que assumem valores que *podem ser contados*. A quantidade de caras e coroas numa série de jogadas, quantas jogadas são necessárias até que eu consiga obter um sucesso em um experimento, assim por diante.

No entanto, considere que queremos saber a probabilidade de um *ser humano* ter *$1,80$m* de altura. Nós *não conseguimos representar esse experimento usando variáveis discretas*, já que a altura do ser humano não é um valor discreto, mas um valor *contínuo*.

É nesse contexto que introduzimos as variáveis aleatórias *contínuas*

#definition[Variável Aleatória Contínua"][
  Uma variável aleatória contínua é uma função
  $
    X: S -> RR
  $
  que associa a cada resultado do espaço amostral $S$ um número real, tal que seu conjunto de valores assumidos ($"Im"(X)$) é *não enumerável*
]

#example[
  Dado um experimento que queremos saber em quanto tempo um carro leva para chegar do local $A$ ao local $B$, o tempo é uma medida *contínua*, logo:
  $
    X = "tempo para o carro sair do ponto A ao B"
  $
  é uma variável contínua
]

== Função de Massa Acumulada
Lembra que nas variáveis discretas, tinhamos definido a função de massa como sendo a probabilidade de cada valor que $X$ pode assumir?
$
  PP(X=x)
$
acontece que essa definição é *inútil* dentro das variáveis contínuas. Por quê? Pela definição básica de probabilidade, nós fazemos
$
  PP(X=x) = ("Quando X assume x")/("Todos os valores possíveis de X")
$
no entanto, como a quantidade de valores que $X$ pode assumir é *infinita*, acaba que, por definição:
$
  PP(X=x) = 0
$
Como podemos trabalhar com essas variáveis então? É aí que entra a *função de massa acumulada*, em vez de pegarmos quando o valor específico acontece, pegamos a probabilidade de obter *valores menores ou iguais a ele*.
$
  F_X (x) = PP(X<=x)
$

Imagine o intervalo $[0,100)$. Queremos sortear um valor desse intervalo ($X in [0,100)$). Como já falamos, se formos falar, por exemplo, de $PP(X=2)=0$ por definição de variável contínua. Vamos supor que cada um dos valores desse intervalo tem igual chance de ser sorteado.

Levando isso em conta e que a função de massa acumulada de $X$ deve seguir as seguintes propriedades:
- $F_X (x)$ é não-decrescente
- $lim_(x->-infinity) F_X (x) = 0$ e $lim_(x->infinity) F_X (x) = 1$

Podemos idealizar uma função acumulada para esse cenário (de forma intuitiva). Como cada valor é igualmente provável, então faz sentido que, conforme a gente vai aumentando $x$ em $F_X (x)$ a função vai seguindo linearmente pra cima, já que é como se, a cada valor, a mesma proabilidade vai se somando com as anteriores. Dessa forma bem intuitiva de se pensar, podemos chegar na seguinte função:
$
  F_X (x) = cases(
    0 "se" x < 0,
    x/100 "se" 0 <= x <= 100,
    1 "se" x > 100
  )
$

Mas antes de prosseguirmos, eu enunciei as propriedades anteriores, mas por que elas são válidas? A primeira propriedade diz que $F_X (x)$ deve ser não-crescente, mas por quê? De uma forma intuitiva *(para ficar matematicamente correta, tem que ter algumas modificações)*, é como se $F_X (x)$ pudesse ser reescrita assim:
$
  PP(X<=x) &= PP(X<=x-1) + PP(X=x)   \

  F_X (x) &= F_X (x-1) + PP(X=x)
$

Então a cada novo valor que eu adiciono, a função cresce, do contrário, eu precisaria que $PP(X=x)$ fosse *negativo*, o que é impossível. Reforçando que isso é uma abordagem intuitiva e não está matematicamente correta.

A segunda propriedade fala sobre a função ser limitada em $1$ superiormente e em $0$ inferiormente. Seguindo na mesma lógica de uma argumentação não-rigorosa e intuitiva, em um experimento, temos o espaço amostral dos nossos eventos. A probabilidade de que *algum evento ocorra* é sempre $1$, e essa probabilidade pode ser representada como a soma das probabilidades de todos os eventos possíveis no meu espaço amostral (algo como _ou valor $x$, ou valor $y$, ou valor $z$, ..._ para todos os valores do espaço amostral). Aqui é a mesma lógica, conforme nós aumentamos o $x$ em $F_X (x)$, estamos cada vez mais, entre várias aspas, "chegando no limite do espaço amostral", então a função acumulada vai se aproximar cada vez mais de $1$, a mesma lógica vale para conforme diminuímos o valor de $x$.

== Função de Densidade
A visão intuitiva é muito legal, mas temos que começar a ver definições mais rigorosas. Uma definição muito importante é a *função de densidade* (que nada mais é que a derivada da função acumulada)

#definition("Função de Densidade de Probabilidade")[
  Seja $X$ uma variável aleatória contínua, definimos sua função de densidade de probabilidade como:
  $
    f_X (x) = dif / (dif x) F_X (x)
  $
]
#example[
  Usando o exemplo do início do capítulo
  $
    F_X (x) = cases(
      0 "se" x < 0,
      x/100 "se" 0 <= x <= 100,
      1 "se" x > 100
    )
  $
  temos que a sua fdp é dada por
  $
    f_X (x) = cases(
      0 "se" x < 0,
      1/100 "se" 0 <= x <= 100,
      0 "se" x > 100
    )
  $
]

Essa definição é interessante pois nos permite trazer outra definição de variável aleatória contínua.

#definition("Variável Aleatória Absolutamente Contínua")[
  Dizemos que $X$ é uma variável aleatória absolutamente contínua quando $exists f_X : RR -> RR$ com $f_X (x) >= 0 space forall x$ tal que:
  $
    F_X (x) = PP(X<=x) = integral_(-infinity)^(x) f_X (t) dif t
  $
]

Aqui nesses resumos, utilizaremos apenas variáveis contínuas que se encaixen na definição de *absolutamente* contínuas, o que facilita bastante nossa vida.

Por conta dessa definição, temos algumas propriedades que derivam diretamente dela:

#theorem[
  $
    integral_(-infinity)^(+infinity) f_X (t) dif t = 1
  $
]

#theorem[
  $
    f_X (x) >= 0
  $
]

#theorem[
  $
    PP(a<=X<=b) = integral_(a)^(b) f_X (t) dif t
  $
]

Podemos agora nos perguntar se $f_X (x_0)$ tem algum significado! Afinal, $F_X (x_0)$ traz uma interpretação diretamente da definição. Primeira coisa, podemos reescrever o seguinte:
$
  f_X (x_0) dot Delta x approx integral_(x_0)^(x_0+Delta x) f_X (t) dif t = PP(X in [x_0, x_0+Delta x])
$

Ou seja, como $f_X$ representa a taxa de crescimento da função acumulada, ela indica *quais valores são mais prováveis*. Como assim? Se temos que $f_X (a)$ é relativamente baixo, no entanto, com um $epsilon > 0$, temos que $f_X (a+epsilon)$ já é um valor grande, isso indica que os números entre $a$ e $a+epsilon$ são mais prováveis (pois a taxa ser grande, quer dizer que a função acumulada ta aumentando muito rápido).

== Valor Esperado
Também temos a definição de valor esperado para variáveis contínuas!

#definition("Valor Esperado para Variáveis Contínuas")[
  Dado uma variável contínua $X$, temos que a esperança de $X$, denotada por $EE[X]$ é dada por:
  $
    EE[X] = integral_(-infinity)^(infinity) x f_X (x) dif x
  $
  desde que a integral seja bem definida (pode divergir)
]

Dessa definição, há paralelos que conseguimos fazer das definições e teoremas que vimos para variáveis discretas.

#theorem([LOTUS])[
  Seja $X$ uma variável aleatória discreta, $h$ uma função e $Y = h(X)$:
  $
    EE[Y] = EE[h(X)] = integral_(-infinity)^(infinity) y g(y) dif y = integral_(-infinity)^(infinity) h(x) f_X (x) dif x
  $
]<lotus>

Com o teorema do LOTUS, a definição de variância para $X$ sai facilmente.

#definition("Variância para Variáveis Contínuas")[
  Seja $X$ uma variável aleatória contínua, temos que sua variância é definida como
  $
    VV[X] = EE[(X - EE[X])^2] = integral_(-infinity)^infinity (x - EE[X])^2 f_X (x) dif x
  $
]


== Quantis
Também podemos definir os famosos *quantis*, que nada mais são que a definição inversa da probabilidade

#definition([q-quantil])[
  O $q$-quantil de uma variável aleatória contínua $X$ (com $q in (0,1)$), é qualquer valor $x_q$ tal que
  $
    F_X (x_q) = q
  $
]

== Moda
Outra definição interessante é a de *moda*. Para variáveis aleatórias discretas, a definição é bem direta, o valor de $X$ que maximiza $PP(X=x)$. No entanto, levar essa definição para as variáveis contínuas é meio impossível, como fazemos então?

#definition("Moda para Variáveis Contínuas")[
  A moda de uma variável contínua $X$ é o valor $x$ onde *$f_X (x)$ é máximo*, ou seja:
  $
    x "tal que" f'_X (x) = 0
  $
]

A ideia por trás dessa definição pode ser entendia na mesma ideia da explicação não-rigorosa do significado de $f_X (x_0)$. Se $f_X (x_0)$ indica como os valores próximos de $x_0$ contribuem para a probabilidade, eu quero pegar o valor que *mais contribui*, que seria justamente o que *maximiza* $f_X (x)$

== Densidades de Transformações
Em problemas reais, é muito comum acontecer de termos uma variável aleatória $X$ com uma densidade $f_X$, no entanto, queremos descobrir a densidade de uma transformação $Y = h(X)$, como fazemos?

#theorem([Densidade de uma transformação monotônica])[
  Se $X$ é uma v.a contínua com densidade $f_X (x)$ e $Y=h(X)$ com $h$ sendo uma função monotônica, então temos que a densidade de $Y$ é dada por:
  $
    f_Y (y) = (f_X (x)) / (|h'(x)|)
  $
]<monotonic-transformation-density>
#proof[
  Seja $F_X (x) = PP(X<=x)$, então $PP(Y<=y) = PP(h(X) <= h(x))$. Como $h$ é monotônica, vamos analisar ambos os casos:

  Se $h$ é *crescente*, então temos:
  $
    PP(h(X)<=h(x)) = PP(X<=x) = F_X (x) => F_X (x) = F_Y (y)
  $
  então derivando ambos os lados em relação a $x$, temos:
  $
    f_Y (h(x)) dot h'(x) = f_X (x)    \

    <=> f_Y (y) = (f_X (x)) / (h'(x))
  $

  Se $h$ é *decrescente*, então temos:
  $
    PP(h(X)<=h(x)) = PP(X>=x) = 1 - F_X (x) => 1 - F_X (x) = F_Y (y)
  $
  então derivando ambos os lados em relação a $x$, temos:
  $
    f_Y (h(x)) dot h'(x) = -f_X (x)    \

    <=> f_Y (y) = (f_X (x)) / (|h'(x)|)
  $
  Aqui eu posso colocar o módulo pois $h'(x)$ é negativo sempre ($h$ é decrescente)
]

== Desigualdade de Chebyshev
Já discorremos sobre essa desigualdade no resumo da A1, então vou apeans enunciar o teorema e sua demonstração para variáveis aleatórias contínuas.

#theorem([Desigualdade de Chebyshev])[
  Seja $X$ uma v.a contínua com valor esperado $mu = EE[X]$ e desvio-padrão $sigma = sigma(X)$, então:
  $
    PP(mu - k sigma < X < mu + k sigma) >= 1 - 1/k^2
  $
  ou
  $
    PP(|X - mu| > k sigma) <= 1/k^2
  $
]
#proof[
  $
    VV[X] = integral_(-infinity)^(infinity) (x - mu)^2 f(x) dif x    \

    = integral_(-infinity)^(mu - k sigma) (x - mu)^2 f(x) dif x + integral_(mu - k sigma)^(mu + k sigma) (x - mu)^2 f(x) dif x + integral_(mu + k sigma)^infinity (x - mu)^2 f(x) dif x     \

    >= integral_(-infinity)^(mu - k sigma) (k sigma)^2 f(x) dif x + integral_(mu + k sigma)^infinity (k sigma)^2 f(x) dif x     \

    = (k sigma)^2 (integral_(-infinity)^(mu - k sigma) f(x) dif x + integral_(mu + k sigma)^infinity f(x) dif x)    \

    = k^2 sigma^2 [ PP(X<=mu-k sigma) + PP(X>= mu + k sigma) ]    \

    = k^2 sigma^2 [ PP(|X-mu| >= k sigma) ]     \

    => 1 / k^2 >= PP(|X-mu| >= k sigma)
  $
]

#pagebreak()

#align(center+horizon)[
  = Distribuições de Variáveis Aleatórias Contínuas
]

#pagebreak()

== Distribuições
Assim como em variáveis aleatórias discretas, as contínuas também possuem distribuições pré-definidas e conhecidas. Nessa seção, vamos comentar sobre elas e suas propriedades

== Uniforme
É a distribuição contínua base, já falamos sobre ela no início do capítulo anterior! Ela é definida sobre um intervalo e a ideia é que todos os valores são igualmente prováveis de sair em um sorteio.

#definition([Distribuição Uniforme])[
  Uma variável aleatória contínua $U$ tem distribuição uniforme no intervalo $(a,b)$ se sua fdp é dada por:
  $
    f_U (u) = cases(
      1/(b-a) "se" a < x < b,
      0 "caso contrário"
    )
  $
  ou seja, $f_U (u)$ é constante. Denotamos $U ~ "Unif"(a,b)$
]

#theorem[
  Seja $U ~ "Unif"(a,b)$ e $(c,d)$ um subintervalo de $(a,b)$ com tamanho $l = d - c$, então $PP(c < U < d) prop l$
]
#proof[
  Como a fdp de $U$ é constante $1/(b-a)$, a área da fdp em baixo de $(c,d)$ é $l/(b-a)$, que é $l$ vezes a constante.
]

#theorem[
  Seja $U ~ "Unif"(a,b)$ e $(c,d)$ é um subintervalo contido em $(a,b)$, então a distribuição de $U$ dado que $U in (c,d)$ é uma $"Unif"(c,d)$
]
#proof[
  Para $u in (c,d)$:
  $
    PP(U<=u|U in (c,d)) &= PP(U <= u, U < d, U > c) / PP(U in (c,d))    \

    &= PP(U in (c, u]) / PP(U in (c,d))     \

    &= (u - c)/(d - c)
  $
]

#theorem([Média e Variância])[
  Seja $U ~ "Unif"(a,b)$, temos que
  $
    EE[U] = (a+b)/2   \

    VV[U] = (b-a)^2/12
  $
]
#proof[
  $
    EE[U] = integral_(a)^b x f_X (x) dif x = integral_a^b x 1/(b-a) dif x = 1/(b-a) (b^2/2 - a^2/2) = (a+b)/2
  $
  $
    VV[U] = EE[U^2] - (EE[U])^2 &= 1/3 (b^3 - a^3)/(b-a) - (a+b)^2/2    \

    &= (a^2 + a b + b^2)/3 - (a^2 + 2 a b + b^2)/4    \

    &= (4 a^2 + 4 a b + 4b^2 - 3 a^2 - 6 a b - 3b^2) / 12   \

    &= (b-a)^2/12
  $
]

== Exponencial
Essa é a primeira distribuição que vamos conseguir ver aplicada com uma pequena história. Ela é como uma *extensão da gemométrica para variáveis contínuas*. Lembrando que a geométrica mede a probabilidade de cair um acerto depois de $r$ fracassos.

Considere o cenário onde temos que $X$ é a quantidade de vezes que um evento ocorre dentro de um intervalo de tempo específico (por exemplo, quantos clientes chegam em uma loja dentro de $1$ dia).

Sabemos que $X$ ocorre em média $lambda$ vezes por unidade de tempo (nesse nosso exemplo, a unidade de tempo seria os dias).

Considere agora um intervalo de tempo $[0,t]$, nesse nosso exemplo, seria um intervalo de dias (pode ser fracionário, um dia e meio, um quarto de dia, assim por diante).

Se em $1$ dia eu sei que $lambda$ pessoas chegam na minha loja, então em um intervalo $[0,t]$, vai ter uma média de $lambda t$ pessoas chegando. Se eu tenho uma média de $lambda t$, eu posso dizer que a quantidade de pessoas que chega dentro desse intervalo *também* é uma Poisson $Y ~ "Poisson"(lambda t)$ (assim como $X$, mas o $X$ foi utilizado mais para não se estranhar que $Y$ é uma Poisson durante a construção do raciocínio). Temos então:
$
  PP(X=k) = (lambda t)^k / k! e^(-lambda t)
$

Defina agora $T$ como sendo o exato momento no tempo *quando* a *primeira pessoa chegou na loja*. A variável aleatória $T$ é dita ter uma distribuição *exponencial*

#definition([Distribuição Exponencial])[
  Uma variável aleatória contínua tem distribuição exponencial com parâmetro $lambda > 0$ se sua fdp é dada por
  $
    f_X (x) = lambda e^(-lambda x)
  $
  e sua fda é dada por
  $
    F_X (x) = 1 - e^(-lambda x)
  $
]

Perceba que, para a conclusão dessa fda, podemos utilizar a história que estávamos vendo. Dado que $T$ é o momento que o primeiro evento ocorreu, temos que, se $T > t$, então $Y = 0$, dessa forma, temos:
$
  PP(T<=t) = 1 - PP(T > t) = 1 - PP(X=0) = 1 - (lambda t)^0 / 0! e^(-lambda t) = 1 - e^(-lambda t)
$

#theorem([Média e Variância])[
  Seja $T ~ "Exp"(lambda)$, temos que
  $
    EE[T] = 1/lambda    \

    VV[T] = 1/lambda^2
  $
]
#proof[
  $
    EE[T] = integral_(0)^(infinity) t lambda e^(-lambda t) dif t = lr((-t e^(-lambda t) - e^(-lambda t)/lambda)|)^(infinity)_(0) = 1/lambda
  $
  Podemos agora descobrir $EE[T^2]$. Temos então
  $
    EE[T^2] = integral_0^infinity t^2 lambda e^(-lambda t) dif t
  $
  Utilizando de integral por partes, temos que
  $
    EE[T^2] = lr((-t^2 e^(-lambda t))|)_0^infinity + 2 integral_0^infinity t e^(-lambda t) dif t = 2/lambda EE[T]
  $
  logo, temos que
  $
    VV[T] = 2/lambda^2 - 1/lambda^2 = 1/lambda^2
  $
]

#theorem()[
  Se $T ~ "Exp"(lambda)$ e $Y = a T$, então $Y ~ "Exp"(lambda/a)$
]
#proof[
  Utilizando do @monotonic-transformation-density
  $
    f_Y (y) = (f_T (t)) / a = (lambda e^(-lambda t)) / a = (lambda / a) e^(-(lambda / a) y)
  $
]

#corollary[
  Se $T ~ "Exp"(lambda)$, então $lambda T ~ "Exp"(1)$
]

A ideia desse teorema é bem intuitiva. Se $T$ consiste no momento em que o primeiro evento ocorreu, e são em média $lambda$ eventos a cada unidade, se eu multiplico o momento $T$, por $a$, eu estou distanciando o momento $T$ em $a$ vezes, é como se eu estivesse fazendo com que o evento acontecesse menos vezes por unidade de tempo, acaba que, por consequência que já vimos, é como se alterássemos a média de eventos dividindo por $a$ também.

Outra propriedade *muito interessante* da exponencial é uma que chamamos de *falta de memória*, vamos enunciar ela e demonstrá-la, depois discorremos

#theorem([Propriedade da Irracionalidade da Exponencial (Memoryless)])[
  Uma distribuição de probabilidade tem a propriedade da irracionalidade se uma variável aleatória $X$ com essa distribuição satisfaz:
  $
    PP(X >= s+t | X>=s) = PP(X >= t) quad forall s,t>0
  $
  A função exponencial satisfaz essa propriedade
]
#proof[
  $
    PP(X >= s+t | X>=s) &= PP(X>=s+t,X>=s)/PP(X>=s)     \

    &= PP(X>=s+t)/PP(X>=s)    \

    &= e^(-(s+t) lambda) / e^(-s lambda)    \

    &= e^(-t lambda) = PP(X>=t)
  $
]

Suponha que você tem uma lâmpada perfeita, ela não se desgasta sozinha e só queima por conta de acidentes elétricos, curtos e afins. A fabricante disse que a vida útil dessa lâmpada segue uma distribuição exponencial com média de $1000$ horas. Considere que nossa lâmpada já está acessa há $800$ horas, qual seria a probabilidade de a lâmpada durar mais $500$ horas? Pela propriedade memoryless, *foda-se* essas $800$ horas, nossa lâmpada perfeita não se desgasta por conta própria, então o fato de ela já estar acessa por $800$ horas não quer dizer absolutamente nada, então ela vai ser a *exata mesma probabilidade* se eu nem tivesse ligado a lâmpada ainda e perguntasse _"*qual a probabilidade de ela durar $500$ horas?*"_. Perceba que esse modelo é ruim para lâmpadas reais, pois elas se desgastam por conta própria.

Outro ponto interessante é que a exponencial é a *única distribuição contínua que tem essa propriedade*

#theorem()[
  Se $X$ é uma variável aleatória contínua com a propriedade memoryless, então $X$ segue uma distribuição exponencial
]
#proof[
  Deixe $F_X (x)$ ser a fda de $X$ e $G_X (x)$ sua função de sobrevivência. A propreidade irracional diz que:
  $
    G(s+t) = G(s)G(t)
  $

  Se aplicarmos repetidamente a equação a um $x$ (ou seja, $x$, depois $2x$ e assim por diante) $n$ vezes, temos
  $
    G(n x) = G(x)^n
  $
  tomando $x=1/n$, temos $G(1) = G(1/n)^n$ ou seja, $G(1/n)=G(1)^(1/n)$

  Combinando ambos os passos acima, para qualquer racional $q=m/n>0$, temos que
  $
    G(q) = G(1)^q
  $

  Para um real $x>=0$, tome uma sequência decrescente que converge para $x$ por cima
  $
    q_1 >= q_2 >= ... >= x quad lim_(k->infinity) q_k = x
  $
  como $G$ é contínua à direita, temos que
  $
    G(x) = lim_(k->infinity) G(q_k) = lim_(k->infinity) G(1)^(q_k) = G(1)^x
  $

  Sabendo que essa propriedade se extende desde os inteiros até os reais, conseguimos agora achar quem é $G(x)$.
  $
    G(x) &= G(1)^x    \

    &= e^(ln G(1) x)
  $
  Como $G(x)$ está entre $0$ e $1$, definimos $lambda = -ln G(1)$, logo
  $
    G(x) = e^(-lambda x) => F(x) = 1-e^(-lambda x)
  $
]

== Gamma
Antes de entrar em detalhes da distribuição em si, precisamos antes definir uma função que vamos utilizar bastante e algumas de suas propriedades. A *função gamma*

=== A Função Gamma

#definition([Função Gamma])[
  Para um $alpha > 0$, definimos a função gamma como
  $
    Gamma(alpha) = integral_0^infinity x^(alpha-1) e^(-x) dif x
  $
]

#theorem[
  Sempre que $Gamma(alpha)$ está bem definida, temos que
  $
    Gamma(alpha+1) = alpha Gamma(alpha)
  $
]<gamma-recursion>
#proof[
  $
    Gamma(alpha+1) = integral_0^infinity x^alpha e^(-x) dif x = (-x^alpha e^(-x))|_0^infinity + alpha integral_0^infinity x^(alpha-1) e^(-x) dif x = alpha Gamma(alpha)
  $
]

#theorem([Equivalência com Fatorial])[
  Para qualquer inteiro positivo $n$, temos que
  $
    Gamma(n) = (n-1)!
  $
]
#proof[
  Caso base $n=1$: $Gamma(1) = 0! = 1$

  Passo indutivo, assumindo que vale para $k$, ou seja, $Gamma(k) = (k-1)!$. Sabemos que, pelo @gamma-recursion, temos que
  $
    Gamma(k+1) = k Gamma(k) = k (k-1)! = k!
  $
]

#theorem[
  $
    Gamma(1/2) = sqrt(pi)
  $
]
#proof[
  Dado que $integral_0^infinity e^(-x^2) dif x = sqrt(pi)/2$, temos que
  $
    Gamma(1/2) = integral_0^infinity e^(-x)/sqrt(x) dif x = integral_0^infinity (e^(-t^2) 2t) / t dif t = 2 integral_0^infinity e^(-t^2) dif t = sqrt(pi)
  $
]

=== Distribuição
Agora que conhecemos a função gamma, podemos definir a distribuição gamma. Vamos manter o cenário que vimos na distribuição exponencial, onde temos uma variável aleatória $X$ que mede a quantidade de vezes que um evento ocorre dentro de um intervalo de tempo específico $[0,t]$ (por exemplo, quantos clientes chegam em uma loja dentro de $1$ dia). No entanto, haviamos definido $T$ como sendo o momento em que o *primeiro* evento ocorreu, e a distribuição exponencial mede justamente isso. E se quisermos saber o momento em que o *segundo* evento ocorreu? Ou o terceiro? Ou o $n$-ésimo? É aí que entra a distribuição gamma, que mede o momento em que o $n$-ésimo evento ocorre. Pela mesma lógica de antes, se o momento que o $n$-ésimo evento ocorreu $T$ é maior que $t$, então o número de eventos que ocorreram dentro do intervalo é *menor* que $n$.
$
  PP(T > t) = PP(X < n) = sum_(k=0)^(n-1) (lambda t)^k / k! e^(-lambda t)   \

  => F_T (t) = 1 - sum_(k=0)^(n-1) (lambda t)^k / k! e^(-lambda t)
$
Derivando ambos os lados para achar a fdp, temos que
$
  f_T (t) = (lambda^n t^(n-1) / (n-1)!) e^(-lambda t)
$

No entanto, estamos trabalhando com variáveis contínuas, então podemos generalizar o $n$ para qualquer número real positivo $alpha$, para isso trocamos o $(n-1)!$ por $Gamma(alpha)$

#definition([Distribuição Gamma])[
  Sejam $alpha, lambda > 0$. Dizemos que a variável aleatória contínua $Z$ tem distribuição gamma com parâmetros $alpha$ e $lambda$ ($Z ~ Gamma(alpha, lambda)$) se sua fdp é dada por
  $
    f_Z (z) = lambda^alpha / Gamma(alpha) z^(alpha-1) e^(-lambda z) quad forall z >= 0
  $
]<gamma-distribution>

#theorem([Média e Variância])[
  Seja $Z ~ Gamma(alpha, lambda)$, temos que
  $
    EE[Z] = alpha / lambda    \

    VV[Z] = alpha / lambda^2
  $
]
#proof[
  $
    EE[Z] = integral_0^infinity z f_Z (z) dif z = 1 / Gamma(alpha) integral_0^infinity (lambda z)^(alpha) e^(-lambda z) dif z
  $
  Se definirmos $x = lambda z$, então $dif x = lambda dif z$, logo:
  $
    EE[Z] = 1 / Gamma(alpha) integral_0^infinity x^alpha e^(-x) (dif x) / lambda = 1 / (lambda Gamma(alpha)) Gamma(alpha+1) = alpha / lambda
  $
  Agora vamos calcular $EE[Z^2]$ para assim obtermos a variância:
  $
    EE[Z^2] = integral_0^infinity z^2 f_Z (z) dif z = 1 / (lambda Gamma(alpha)) integral_0^infinity (lambda z)^(alpha+1) e^(-lambda z) dif z
  $
  utilizando da mesma substituição $x = lambda z$:
  $
    EE[Z^2] = 1 / (lambda^2 Gamma(alpha)) integral_0^infinity x^(alpha+1) e^(-x) dif x = 1 / (lambda^2 Gamma(alpha)) Gamma(alpha+2) = ((alpha+1) alpha) / lambda^2
  $
  Agora podemos aplicar a definição de variância:
  $
    VV[Z] = EE[Z^2] - (EE[Z])^2 = ((alpha+1) alpha) / lambda^2 - (alpha / lambda)^2 = alpha / lambda^2
  $
]

#theorem[
  Se $X ~ Gamma(alpha, lambda)$ e $Z = lambda X$, então $Z ~ Gamma(alpha, 1)$
]
#proof[
  Utilizando do @monotonic-transformation-density, temos que
  $
    f_Z (z) &= (f_X (x)) / lambda   \
    
    &= 1/lambda lambda^alpha / Gamma(alpha) x^(alpha-1) e^(-lambda x)   \
  $
  Agrupando $lambda x = z$ temos que:
  $
    f_Z (z) = 1 / Gamma(alpha) z^(alpha-1) e^(-z)
  $
]

== Normal
A distribuição normal é a mais famosa de todas, aparecendo em basicamente todos os tipos de aplicação. Ela é muito queridinha pois tem diversas propriedades interessantes para certas aplicações e tem vários teoremas que a envolvem, como o Teorema Central do Limite. No entanto, por enquanto, vamos só enunciar ela e suas propriedades. Do contrário das anteriores, a distribuição normal não possui uma história tão intuitiva, mas ela é muito utilizada para modelar fenômenos naturais, como altura de pessoas, peso, temperatura, entre outros.

#definition([Distribuição Normal])[
  Dizemos que uma variável aleatória contínua $X$ tem distribuição normal com média $mu$ e desvio-padrão $sigma > 0$ ($X ~ cal(N)(mu, sigma^2)$) se sua fdp é dada por
  $
    f_X (x) = 1/(sigma sqrt(2 pi)) exp{-(x-mu)^2 / (2 sigma^2)}
  $
]

Nas distribuições anteriores, a gente colocou um teorema para média e variância, no entanto esses valores são parâmetros que você passa para normal. É possível demonstrar, mas não faremos aqui que, se $X ~ cal(N)(mu, sigma^2)$, então $EE[X] = mu$ e $VV[X] = sigma^2$.

#theorem([Simetria da Normal em torno da média])[
  Seja $X ~ cal(N)(mu, sigma^2)$, com fdp $f_X (x)$, temos que
  $
    f_X (mu - x) = f_X (mu + x)
  $
]<normal-symmetry>
#proof[
  Dado um $x$ qualquer, aplicamos:
  $
    f_X (mu - x) = 1/(sigma sqrt(2 pi)) exp{-(mu - x - mu)^2 / (2 sigma^2)} = 1/(sigma sqrt(2 pi)) exp{-(x)^2 / (2 sigma^2)}
  $
  $
    f_X (mu + x) = 1/(sigma sqrt(2 pi)) exp{-(mu + x - mu)^2 / (2 sigma^2)} = 1/(sigma sqrt(2 pi)) exp{-(x)^2 / (2 sigma^2)}
  $
]

#theorem([Transformação Linear de uma Normal])[
  Seja $X ~ cal(N)(mu, sigma^2)$ e $Y = a X + b$, então $Y ~ cal(N)(a mu + b, a^2 sigma^2)$
]
#proof[
  Pela linearidade da esperança, temos que $EE[Y] = a EE[X] + b = a mu + b$. Pela definição de variância, temos que $VV[Y] = VV[a X + b] = a^2 VV[X] = a^2 sigma^2$. Como a distribuição normal é completamente definida por sua média e variância, temos que $Y ~ cal(N)(a mu + b, a^2 sigma^2)$
]

#corollary([Normalização de uma Normal])[
  Seja $X ~ cal(N)(mu, sigma^2)$, então $Z = (X - mu)/sigma ~ cal(N)(0,1)$
]

Por enquanto, vamos enunciar apenas essas propriedades. A Normal tem diversas outras características interessantes, mas nós vamos ver no decorrer do documento.

== Universalidade da Uniforme
Esse é um teorema muito útil, mas confuso de entender. Optei por colocar ele no final da seção de distribuições para que você se acostumasse com elas antes de ler esse teorema. Antes de elaborar sobre seu significado, vamos enunciar ele e o demonstrar

#theorem([Universalidade da Uniforme])[
  Seja $F$ uma função de distribuição acumulada de uma variável aleatória *contínua* e $F$ sendo *estritamente crescente* (ou seja, $F$ possui uma inversa), então temos que:
  + Seja $U ~ "Unif"(0,1)$ e $X = F^(-1) (U)$, então $X$ é uma variável aleatória contínua com distribuição acumulada $F$
  + Se $X$ é uma variável aleatória contínua com distribuição acumulada $F$, então $U = F(X)$ é uma variável aleatória contínua com distribuição uniforme no intervalo $(0,1)$
]<uniform-universality>
#proof[
  Analidando a primeira afirmação, defina $U ~ "Unif"(0,1)$ e $X = F^(-1) (U)$.
  $
    PP(X <= x) = PP(F^(-1) (U) <= x) = PP(U <= F(x)) = PP(U <= u)
  $
  pois havíamos definido que $u = F(x)$

  Para a segunda afirmação, seja $F$ a distribuição acumulada de uma variável aleatória contínua $X$ e queremos achar a distribuição de $U = F(X)$. Vale ressaltar que $F(X) != PP(X<=X)$, mas sim, aplicar a função diretamente em $X$. Por exemplo, suponha que $F(x) = 1 - e^(-lambda x)$, então $F(X) = 1 - e^(-lambda X)$, que é uma variável aleatória. Temos então
  $
    PP(U<=u) = PP(F(X) <= u) = PP(X <= F^(-1)(u)) = F(F^(-1)(u)) = u
  $
  como $u in (0,1)$, isso indica que $U ~ "Unif"(0,1)$
]

O que esse teorema quer me dizer? Ele quer dizer que, se eu tenho uma variável aleatória contínua com distribuição acumulada $F$, então eu consigo transformar ela em uma variável aleatória uniforme no intervalo $(0,1)$ aplicando a função $F$ diretamente nela. Mas qual que é a intuição por trás dessa transformação bizarra? Suponha que $X$ é a altura de uma pessoa sorteada ao acaso dentro de um gurpo. Se $F(x) = 0.9$, isso significa que $90\%$ das pessoas tem altura menor que $x$. Se eu sortear uma pessoa, qual é a chance de ela estar $75\%$ abaixo da altura $x$? A chance é de $75\%$! Justamente o que falamos de
$
  PP(F(X)<=u) = u
$

Mas e a volta? Sabemos que $U$ vive dentro do intervalo $(0,1)$. Podemos interpretar $U$ como uma probabilidade, do que? Não importa, mas é uma probabilidade. Se eu tenho essa probabilidade, quando eu pego ela e jogo dentro de um domínio $RR$ (justamente o que a função $F^(-1)$ faz), é como se eu dissesse: _"A probabilidade $0.2$ vai ser do ponto $x=1.6$, já a probabilidade $0.8$ vai ser do ponto $x=2.3$"_. Utilizando da minha analogia anterior com alturas, é como se eu falasse: _"$20\%$ da minha população vai estar abaixo da altura $x=1.6$, já $80\%$ vai estar abaixo da altura $x=2.3$"_. Mas com essa definição, fica bem óbvio que a distribuição acumulada dessa minha altura vai ser a regra inversa que eu usei pra assinalar as probabilidades (se eu falei que $0.8$ é a probabilidade de estar abaixo de $x=2.3$, então eu preciso da função que me diga que a probabilidade de estar abaixo de $x=2.3$ é $0.8$), como eu usei $F^(-1)$ para assinalar as probabilidades, então a distribuição acumulada vai ser justamente $F$.

Mas como exatamente essa propriedade é útil? Hoje em dia você tem várias bibliotecas de programação que geram números aleatórios com a distribuição que você escolher, mas imagina que você, por algum motivo (talvez sua empresa te queira ver sofrer), não pode utilizar essas bibliotecas, como você faria para obter uma variável aleatória $T$ com distribuição exponencial, por exemplo? Para gerar uma variável aleatória uniforme entre $0$ e $1$ é bem fácil, seus chefes deixaram você pegar uma função pronta que gera números aleatórios uniformes entre $0$ e $1$, mas não te deixaram utilizar nenhuma função pronta que gere números aleatórios com distribuição exponencial. Como você faria? Pelo @uniform-universality, você poderia gerar um número a partir dessa função e aplicar a função inversa da distribuição acumulada da exponencial! Veja o código de exemplo a seguir

```python
import math
import random

def exponencial(lam: float) -> float:
    """Gera uma amostra Exp(lam) pelo método da transformada inversa."""
    if lam <= 0:
        raise ValueError("lambda deve ser positivo")

    u = random.random()  # uniforme em [0, 1)
    return -math.log1p(-u) / lam
```

Essa função pega o valor $u$ e aplica a inversa da distribuição acumulada da exponencial, que é $F^(-1)(u) = -ln(1-u)/lambda$. A função `math.log1p` é utilizada para calcular o logaritmo natural de $1-u$ de forma mais precisa para valores pequenos de $u$.

Mesmo que você não precise implementar isso, vale ressaltar que pode ocorrer de você querer implementar uma distribuição que não existe pronta em nenhuma biblioteca, e nesse caso, você pode utilizar do @uniform-universality para gerar números aleatórios com a distribuição que você quiser.

#pagebreak()

#align(center+horizon)[
  = Variáveis Aleatórias Contínuas Bidimensionais
]

#pagebreak()

== Introdução
Essa seção é mais focada para o curso de Ciência de Dados, afinal, como isso me ajuda nas minhas análises? Suponha que no meu dataset, temos duas colunas: "Tamanho de Terreno" e "Preço do Terreno". Intuitivamente, conseguimos saber que essas duas variáveis tem uma relação, mas como quantificar isso? Como talvez tentar prever uma dado que sabemos o valor da outra? Isso é possível? É aí que entramos no âmbito de trabalhar com múltiplas variáveis aleatórias.

O âmbito de multivariação é bem complexo, e trata com $n$ variáveis de uma vez. Aqui nós abordaremos num contexto de *duas variáveis*, mas *todos* os teoremas são aplicáveis para $n$ variáveis. A ideia é que, se conseguimos entender o caso de duas variáveis, conseguimos generalizar para $n$ variáveis facilmente.

== Definições
Com variáveis únicas contínuas e discretas, nós definiamos suas distribuições para estar dentro de um intervalo. No entanto, com duas variáveis, precisamos definir uma *distribuição conjunta* que dita como *ambas as variáveis* se comportam.

#definition([Densidade Conjunta])[
  Uma função de densidade conjunta $f_(X,Y) (x, y)$ das variáveis aleatórias $X$ e $Y$ é uma função que satisfaz:
  $
    PP((X,Y) in A) = integral_A f_(X,Y) (x,y) dif x dif y quad (A subset.eq RR^2)
  $
  de forma que elas satisfaz as seguintes propriedades:
  + $f_(X,Y) (x, y) >= 0 quad forall (x,y) in RR^2$
  + $integral_(RR^2) f_(X,Y) (x,y) dif x dif y = 1$
]

Também podemos expandir as definições de média e variância para o caso de duas variáveis aleatórias.

#definition([Média e Variância])[
  Dada uma função de densidade conjunta $f_(X,Y) (x, y)$, temos que:
  $
    EE[X] = integral_(RR^2) x f_(X,Y) (x,y) dif x dif y    \

    EE[Y] = integral_(RR^2) y f_(X,Y) (x,y) dif x dif y    \

    VV[X] = EE[X^2] - (EE[X])^2    \

    VV[Y] = EE[Y^2] - (EE[Y])^2
  $
]

De forma que o teorema do @lotus também vale aqui com uma pequena alteração

#theorem([LOTUS Multivariado])[
  Seja $g(x, y)$ uma função de duas variáveis, e $f_(X,Y) (x, y)$ a função de densidade conjunta de $X$ e $Y$. Então:
  $
    EE[g(X, Y)] = integral_(RR^2) g(x, y) f_(X,Y) (x,y) dif x dif y
  $
]<lotus-multivariate>

Conseguimos também obter a densidade marginal de uma variável aleatória contínua a partir da densidade conjunta, assim como fizemos com variáveis discretas. Nas discretas, fazemos:
$
  PP(X=x) = sum_(y in RR) PP(X=x, Y=y)
$

#theorem([Densidade Marginal])[
  Seja $f_(X,Y) (x, y)$ a densidade conjunta de $X$ e $Y$. Então, a densidade marginal de $X$ é dada por
  $
    f_X (x) = integral_(-infinity)^(infinity) f_(X,Y) (x,y) dif y
  $
  e a densidade marginal de $Y$ é dada por
  $
    f_Y (y) = integral_(-infinity)^(infinity) f_(X,Y) (x,y) dif x
  $
]

Como estamos trabalhando com duas variáveis, podemos também definir probabilidades condicionais!

#definition([Distribuição condicional])[
  Dadas duas v.a contínuas $X$ e $Y$ com densidade conjunta $f_(X,Y) (x, y)$, a distribuição condicional de $X$ dado que $Y=y$ é dada por
  $
    f_(X|Y) (x|y) = (f_(X,Y) (x,y)) / (f_Y (y))
  $
]

Com essa definição, conseguimos também definir a esperança condicional de $X$ dado que $Y=y$:

#definition([Esperança condicional])[
  Dadas duas v.a contínuas $X$ e $Y$ com densidade conjunta $f_(X,Y) (x, y)$, a esperança condicional de $X$ dado que $Y=y$ é dada por
  $
    EE[X|Y=y] = integral_(-infinity)^(infinity) x f_(X|Y) (x|y) dif x
  $
]

Não só isso, como a definição de independência também se mantém para variáveis contínuas, mas com uma pequena alteração. Nas discretas, dizemos que $X$ e $Y$ são independentes se
$
  PP(X=x, Y=y) = PP(X=x) PP(Y=y)
$

#definition([Independência])[
  Duas v.a contínuas $X$ e $Y$ são independentes se
  $
    f_(X,Y) (x,y) = f_X (x) f_Y (y)
  $
]

== Propriedades e Teoremas

Com essas definições, podemos agora enunciar alguns teoremas interessantes dentro desse contexto.

=== Independência

#theorem[
  $X$ e $Y$ são independentes $<=>$ $f_(X,Y) (x,y) = g(x) h(y)$ dentro de um retângulo $[a,b] times [c,d]$
]
#proof[
  Definindo $[a,b] times [c,d] = A$, vamos começar pela volta
  $
    f_(X,Y) (x,y) = g(x) h(y) => integral_(RR^2) g(x) h(y) dif x dif y = integral_a^b g(x) dif x integral_c^d h(y) dif y = 1
  $
  se definirmos:
  $
    f_X (x) = g(x) integral_(c)^(d) h(y) dif y    \

    f_Y (y) = h(y) integral_(a)^(b) g(x) dif x
  $
  vamos ter que
  $
    f_(X) (x) f_Y (y) = g(x) h(y) integral_(c)^(d) h(y) dif y integral_(a)^(b) g(x) dif x = g(x) h(y) = f_(X,Y) (x,y)
  $

  Para a ida, basta escolhermos $g(x) = f_X (x)$ e $h(y) = f_Y (y)$
]

Esse teorema é útil para conseguirmos identificar facilmente quando duas variáveis são independentes. Se a densidade conjunta delas for um produto de duas funções, uma que depende apenas de $x$ e outra que depende apenas de $y$, então elas são independentes, mesmo que as funções em si não sejam densidades. Parece confuso como isso pode ser possível, mas acontece que ao integrar ambas, os seus valores se compensam.

#example[
  Tome no quadrado $[0,1] times [0,1]$ a seguinte densidade
  $
    f_(X,Y) (x,y) = 4 x y
  $
  aqui, tomamos
  $
    f_(X) (x) = x   \

    f_Y (y) = 4 y
  $

  nenhuma é uma densidade, veja:
  $
    integral_0^1 f_X (x) dif x = 1/2 != 1    \

    integral_0^1 f_Y (y) dif y = 2 != 1
  $
  no entanto, multiplicando ambas, temos que
  $
    integral_0^1 integral_0^1 f_X (x) f_Y (y) dif x dif y    \

    => integral_0^1 f_X (x) dif x integral_0^1 f_Y (y) dif y    \

    => 1/2 dot 2 = 1
  $
  Logo, como integra $1$ e é sempre positivo, temos que $f_(X,Y) (x,y)$ é uma densidade conjunta, e como ela é um produto de duas funções, temos que $X$ e $Y$ são independentes
]

Vale ressaltar que para que o teorema seja válido, toda a função de densidade deve estar dentro do retângulo. Se houver massa fora dele (se a função for diferente de $0$ fora do retângulo), *nada se pode concluír sobre a dependência de $X$ e $Y$*.

=== Esperança Condicional e Covariância sobre Independência
O próximo teorema traz uma concretização matemática de uma intuição que temos quando falamos de $EE[X|Y]$. Quando pensamos em duas variáveis aleatórias, se o valor de $Y$ tem algum poder sobre o valor de $X$, é natural pensar que $EE[X|Y]$ será diferente para cada valor de $Y$. Porém, se $X$ e $Y$ são independentes, então o valor de $Y$ não tem influência sobre o valor de $X$, logo, a esperança condicional de $X$ dado que $Y=y$ será a mesma para qualquer valor de $y$, e será igual à esperança de $X$.

#theorem[
  Se $X$ e $Y$ são independentes, então $EE[X|Y=y] = EE[X]$ e $"Cov"(X,Y) = 0$
]
#proof[
  Sabemos que $"Cov"(X,Y) = EE[X Y] - EE[X] EE[Y]$. Vamos calcular $EE[X Y]$ e mostrar que $EE[X Y] = EE[X] EE[Y]$, o que implica que $"Cov"(X,Y) = 0$. Pelo @lotus-multivariate, temos que
  $
    EE[X Y] &= integral_(RR^2) x y f_(X,Y) (x,y) dif x dif y   \

    &= integral_(RR^2) x y f_X (x) f_Y (y) dif x dif y   \

    &= integral_(RR) x f_X (x) dif x integral_(RR) y f_Y (y) dif y   \

    &= EE[X] EE[Y]
  $

  Já para a esperança condicional, temos que
  $
    EE[X|Y=y] &= integral_(-infinity)^(infinity) x f_(X|Y) (x|y) dif x    \

    &= integral_(-infinity)^(infinity) x (f_(X,Y) (x,y)) / (f_Y (y)) dif x    \

    &= integral_(-infinity)^(infinity) x (f_X (x) f_Y (y)) / (f_Y (y)) dif x    \

    &= integral_(-infinity)^(infinity) x f_X (x) dif x = EE[X]
  $
]

=== Transformações
Agora voltamos ao mesmo problema que tinhamos no primeiro capítulo desse documento, dado que eu tenho duas variáveis aleatórias, e eu aplico uma função nelas gerando duas novas variáveis, como eu consigo achar a densidade conjunta dessas novas variáveis?

#theorem[
  Sejam $X$ e $Y$ duas v.a contínuas com densidade conjunta $f_(X,Y) (x,y)$, e seja $W = g(X,Y)$ e $Z = h(X,Y)$, vamos ter que
  $
    f_(W,Z) (w,z) = f_(X,Y) (x,y) |J| quad forall (w,z) in RR^2   \

    J = mat(
      (partial x) / (partial w), (partial x) / (partial z);

      (partial y) / (partial w), (partial y) / (partial z)
    )
  $

  De forma que $J$ nunca se anula na região de interesse, a função $g$ e $h$ são *bijetivas* (ou seja, possuem inversas) e $f_(X,Y)$ é contínua em seu domínio
]
#proof[
  A demonstração formal não foi abordada e nem é necessária, no entanto, vamos analisar uma demonstração um pouco mais intuitiva.

  Seja $R$ a região de interesse onde $(X,Y)$ está definido e $T$ a transformação que leva $(X,Y)$ para $(W,Z)$, temos como premissa que $T$ é uma transformação bijetiva de $R$ para $T(R)$. Ou seja:
  $
    PP((X,Y) in R) = PP((W,Z) in T(R))    \

    integral_R f_(X,Y) (x,y) dif x dif y = integral_(T(R)) f_(W,Z) (w,z) dif w dif z
  $
  do cálculo multivariado, sabemos que:
  $
    integral_R f_(X,Y) (x,y) dif x dif y = integral_(T(R)) f_(X,Y) (x,y) |(partial(x,y))/(partial(w,z))| dif w dif z    \

    => f_(X,Y) (x,y) |(partial(x,y))/(partial(w,z))| = f_(W,Z) (w,z)
  $
]

#example[
  Seja $f_(X, Y) (x,y) = e^(-x-y)$ para $x > 0$ e $y > 0$ e $0$ caso contrário. Considere as transformações $W = X + Y$ e $Z = X - Y$. Primeiro, vamos inverter ambas as transformações para achar $X$ e $Y$ em função de $W$ e $Z$:
  $
    x = (w + z)/2    \
    y = (w - z)/2
  $
  com isso, conseguimos ver o suporte de $W$ e $Z$
  $
    x > 0 => w + z > 0 => z > -w    \
    y > 0 => w - z > 0 => z < w   \

    => z in (-w, w) quad forall w > 0
  $
  Agora, vamos calcular o determinante jacobiano
  $
    lr(|mat(
      (partial x) / (partial w), (partial x) / (partial z);

      (partial y) / (partial w), (partial y) / (partial z)
    )|) = lr(|mat(
      1/2, 1/2;

      1/2, -1/2
    )|) = -1/2
  $
  logo, vamos aplicar o módulo desse determinante, que é $1/2$.

  Aplicando a fórmula, vamos ter que
  $
    f_(W,Z) (w,z) = f_(X,Y) (x,y) |J| = 1/2 e^(-(w+z)/2 - (w-z)/2) = 1/2 e^(-w)
  $

  Perceba que essa função pode ser fatorada em $h(w) = 1/2 e^(-w)$ e $g(z) = 1$, no entanto, $W$ e $Z$ não são independentes, pois o seu suporte *não é um retângulo* (o suporte de $z$ depende diretamente de $w$).
]

== Adão e Eva
São dois teoremas muito importantes dentro da probabilidade. Vamos enunciar cada um deles e depois vamos analisar o que eles significam.

#theorem([Lei de Adão ou Iteratividade da Esperança])[
  Seja $X$ e $Y$ duas v.a contínuas, temos que
  $
    EE[X] = EE[EE[X|Y]]
  $
]<adam-law>
#proof[
  $
    EE[X|Y] = integral_(-infinity)^(infinity) x f_(X|Y) (x|y) dif x    \
  $
  perceba que isso é uma função de $y$, então, pelo @lotus-multivariate:
  $
    EE[EE[X|Y]] &= integral_(-infinity)^(infinity) EE[X|Y] f_Y (y) dif y    \
    
    &= integral_(-infinity)^(infinity) (integral_(-infinity)^(infinity) x f_(X|Y) (x|y) dif x) f_Y (y) dif y    \

    &= integral_(-infinity)^(infinity) integral_(-infinity)^(infinity) x f_(X|Y) (x|y) f_Y (y) dif x dif y    \

    &= integral_(-infinity)^(infinity) integral_(-infinity)^(infinity) x f_(X,Y) (x,y) dif x dif y    \

    &= EE[X]
  $
]

Esse teorema é muito útil! Imagine que temos uma aplicação e queremos saber a nota média de satisfação $X$. No entanto, dentro da nossa base, temos dois tipos de usuários, os prêmium, e os gratuitos. Sabemos também que $80\%$ dos usuários são *gratuitos* e $20\%$ são *prêmium*. Só que os usuários gratuitos não costumam responder os formulários, então com a tabela a seguir

#figure(
  table(
    columns: 4,

    table.header(
      [plano], [proporção na base], [respostas], [nota média]
    ),

    [gratuito], [$0.8$], [$500$], [$6$],
    [prêmium], [$0.2$], [$500$], [$9$]
  )
)

Se tirássemos a média bruta da satisfação, teríamos $7.5$, só que isso tá enviezado, já que tá tratando como se metade da base fossem usuários prêmium, quando na verdade só $20\%$ são. O que o teorema de Adão nos diz é que podemos calcular a média de satisfação da seguinte forma:
$
  EE[X] = EE[EE[X|Y]] = sum_y EE[X|Y=y] PP(Y=y) = 6 dot 0.8 + 9 dot 0.2 = 6.6
$
Agora sim temos uma estimativa *consistente* da satisfação média da nossa base, e não uma estimativa enviesada.

#theorem([Lei de Eva ou Iteratividade da Variância])[
  Seja $X$ e $Y$ duas v.a contínuas, temos que
  $
    VV[X] = EE[VV[X|Y]] + VV[EE[X|Y]]
  $
]
#proof[
  Seja $g(Y) = EE[X|Y]$, pelo @adam-law, temos que $EE[g(Y)] = EE[X]$, logo:
  $
    EE[VV[X|Y]] = EE[EE[X^2|Y] - g(Y)^2] = EE[X^2] - EE[g(Y)^2]
  $
  temos também que
  $
    VV[EE[X|Y]] = EE[g(Y)^2] - (EE[g(Y)])^2 = EE[g(Y)^2] - (EE[X])^2
  $
  logo, vamos ter que:
  $
    EE[VV[X|Y]] + VV[EE[X|Y]] &= EE[X^2] - EE[g(Y)^2] + EE[g(Y)^2] - (EE[X])^2   \
    
    &= EE[X^2] - (EE[X])^2    \
    
    &= VV[X]
  $
]

Com esse teorema, podemos analisar o cenário anterior com uma pequena alteração na pergunta. Antes, eu queria saber a méida de satisfação da minha base, mas agora, eu gostaria de saber *quanto da variância da minha satisfação é explicada pelo tipo de usuário*? Imagine que agora a minha tabela possui também uma variâinca pelo tipo de usuário:

#figure(
  table(
    columns: 4,

    table.header(
      [plano], [proporção na base], [variância], [nota média]
    ),

    [gratuito], [$0.8$], [$4$], [$6$],
    [prêmium], [$0.2$], [$1$], [$9$]
  )
)

O que a pergunta está nos pedindo é:
$
  VV[EE[X|Y]] / VV[X]
$

Primeiro, calculamos:
$
  EE[VV[X|Y]] = 0.8 dot 4 + 0.2 dot 1 = 3.4
$
que representa a média da variância da satisfação *dentro de cada grupo*. Depois, calculamos:
$
  VV[EE[X|Y]] = 0.8 dot (6 - 6.6)^2 + 0.2 dot (9 - 6.6)^2 = 1.44
$
Que indica a variação entre as médias de cada grupo. Agora fica muito fácil de responder a pergunta:
$
  VV[X] = 3.4 + 1.44 = 4.84
$
$
  VV[EE[X|Y]] / VV[X] = 1.44 / 4.84 approx 30\%
$
Ou seja, da variância que existe nas notas da satisfação, $30\%$ dela é explicada pelo tipo de usuário, e $70\%$ dela é explicada por outros fatores.

#pagebreak()

#align(center+horizon)[
  = Momentos
]

#pagebreak()

== Introdução
Os momentos de uma distribuição são como as características do retrato falado da distribuição. Os momentos nos dão informações muito importantes sobre *como* a distribuição se comporta. É através dos momentos que conseguimos analisar, por exemplo, se uma distribuição é simétrica ou enviesada, se ela é mais achatada ou mais pontuda, entre outras características. Além disso, os momentos são muito utilizados para *estimar* parâmetros de distribuições, como média e variância.

== Medidas de Centralidade
Antes de adentrar nos momentos, vamos falar um pouco das medidas de centralidade de uma distribuição! Já vimos anteriormente o conceito de média, que indica mais ou menos o meio da distribuição. No entanto, a média não é a única medida de centralidade que existe.

#definition([Mediana])[
  Dizemos que $c$ é a mediana de uma variável aleatória $X$ se
  $
    PP(X <= c) = PP(X >= c) = 0.5
  $
]

#definition([Moda])[
  Para uma variável aleatória discreta $X$, dizemos que $c$ é a moda dessa variável se $c$ maximiza a função de massa de probabilidade, ou seja:
  $
    PP(X = c) >= PP(X = x) quad forall x in "Dom"(X)
  $
  Já se $X$ for uma variável aleatória contínua, a moda é o valor que maximiza a função de densidade de probabilidade.
  $
    f_X (c) >= f_X (x) quad forall x in RR
  $
]

Cada uma dessas medidas de centralidade possuem suas vantagens, desvantagens, casos de bom uso ou de mal uso. Por exemplo, vamos supor que eu tenho um conjunto de dados com informações de casas e a coluna que eu to analisando é a "Preço da Casa", eu poderia dizer que essa coluna é uma variável aleatória com uma distribuição específica, e poderia dizer que o próximo valor que eu vou ver é uma dessas medidas de centralidade. A lógica por trás disso é que, se essas medidas são valores que são comuns de ver, faz sentido que o próximo valor que eu analisar será próximo deles.

Mas como eu sei qual dessas medidas de centralidade é melhor para o meu caso? Essa análise requer um estudo mais aprofundado. Vamos supor que na sua empresa, se você errar o valor previsto para o preço da casa, você perde *muito* dinheiro. Então você quer que, ao prever o novo valor da casa, ele seja o *mais próximo possível do valor real*. Nesses casos, podemos utilizar o que chamamos de *funções de perca*. Um bom exemplo de função de perca é a seguinte:
$
  EE[(X - c)^2]
$
onde $c$ é a predição que você quer fazer. Essa função que mostrei, chamada de *perda quadrática*, pune sua predição $c$ se ela se afastar muito do valor real. Por exemplo, se $X=20.000$ e você previu $c=19.000$, a perda será de $1.000^2 = 1.000.000$, parece um valor baixo se erro, mas o quadrado da função faz com que ele cresça muito. Mas será que existe um valor de $c$ que minimiza essa função de perca? Existe sim, mas antes de partir para isso, vamos ver outra função de perca muito comum.

Suponha que na empresa, você errar o valor previsto para o preço da casa não te faça perder tanto dinheiro, porém, a sua perca é *proporcional* ao que você errou. Ou seja, se você errou $1.000$, você perde $1.000$, se você errou $10.000$, você perde $10.000$. Nesse caso, podemos utilizar a seguinte função de perca:
$
  EE[ |X - c| ]
$

Todas essas funções de perca possuem uma solução *fechada* para a predição que as minimiza!

#theorem()[
  Seja $X$ uma variável aleatória com média $mu$ e mediana $m$, temos que:
  - O valor de $c$ que minimiza a função de perca quadrática $EE[(X - c)^2]$ é $c = mu$
  - O valor de $c$ que minimiza a função de perca absoluta $EE[ |X - c| ]$ é $c = m$
]
#proof[
  Antes de demonstrar o teorema em si, vamos demonstrar uma identidade útil que vai nos ajudar da demonstração. Vamos mostrar que
  $
    EE[(X - c)^2] = VV[X] + (mu - c)^2
  $
  Lembrando que $mu = EE[X]$.
  $
    VV[X] &= VV[X - c]    \
    &= EE[(X - c)^2] - (EE[X - c])^2    \
    &= EE[(X - c)^2] - (EE[X] - c)^2    \
    &= EE[(X - c)^2] - (mu - c)^2    \
  $
  Com essa identidade, e lembrando que $VV[X] >= 0$, então temos que
  $
    EE[(X - c)^2] >= EE[(X-mu)^2] quad forall c in RR
  $
  logo, o valor de $c$ que minimiza a função de perca quadrática é $c = mu$.

  Para o segundo resultado, vamos fazer algumas manipulações algébricas na função de perca absoluta. Seja $a != m$, temos que mostrar que:
  $
    EE|X-a| >= EE|X-m| quad forall a in RR    \

    <=> EE(|X-a| - |X-m|) >= 0 quad forall a in RR
  $
  vamos assumir que $m < a$ (o caso $m > a$ é análogo). Vamos ter então:
  - Se $X <= m$, então $|X - a| - |X - m| = (a - X) - (m - X) = a - m$
  - Se $X > m$, então $|X - a| - |X - m| = (X - a) - (X - m) = m - a$

  Defina então as seguintes variáveis:
  $
    Y = |X - a| - |X - m|    \

    I = cases(
      1 quad -> X <= m,
      0 quad -> X > m
    )
  $

  Vamos ter então que:
  $
    EE[Y] = EE[Y dot I] + EE[Y dot (1 - I)]
  $
  como $Y$ e $I$ são independentes, temos que
  $
    EE[Y] &= (a-m) EE[I] + (m-a) EE[1-I]    \

    &= (a-m) PP(X <= m) + (m-a) PP(X > m)    \

    &= (a-m) PP(X <= m) + (m-a) (1 - PP(X <= m))    \

    &= (a-m) [2 dot PP(X <= m) - 1]
  $
  Sabemos que, como $m < a$, a primeira parte é positiva, e pela definição de mediana, temos que $PP(X <= m) >= 0.5$, logo, a segunda parte também é positiva. Portanto, temos que $EE[Y] >= 0$, o que implica que
  $
    EE|X-a| >= EE|X-m| quad forall a in RR
  $
]

Ao mesmo tempo que essas medidas de centralidade (além da variância) são muito úteis, elas não são suficientes pra descrever muitas características de uma distribuição. Veja esse exemplo:

#figure(
  image("images/A2/normal-and-lognormal.png"),
  caption: [Imagem de uma $cal(N)(2,12)$ e uma log-normal com média e variância iguais]
)

A linha vermelha representa uma distribuição normal com média $2$ e variância $12$, enquanto a linha azul representa uma distribuição log-normal com média $2$ e variância $12$. Apesar de ambas possuírem a mesma média e variância, elas são completamente diferentes! A distribuição log-normal é assimétrica, enquanto a normal é simétrica. A distribuição log-normal é mais pontuda, enquanto a normal é mais achatada. Ou seja, essas medidas de centralidade não são suficientes para descrever completamente uma distribuição.

Com isso em mente, chegou a hora de realmente definirmos os momentos e interpretar algumas características de uma distribuição a partir deles.

== Definição

#definition([Momento])[
  Dada uma variável aleatória $X$ com média $mu$ e variãncia $sigma$, temos que
  - O $n$-ésimo momento de $X$ é dado por $EE[X^n]$
  - O $n$-ésimo momento central de $X$ é dado por $EE[(X - mu)^n]$
  - O $n$-ésimo momento padronizado de $X$ é dado por $EE[((X - mu)/sigma)^n]$
]

Com essa definição de momentos, conseguimos definir algumas outras métricas muito úteis para avaliar distribuições!

== Assimetria
Quando falamos de distribuições, é interessante que possamos medir o que chamamos de *assimetria*. Não vamos dar uma definição formal logo de cara, mas pense na assimetria como medir se a pmf ou a pdf (depende se a variável é discreta ou contínua) é _"torta"_. Para dizer se uma distribuição é torta ou não, nós analisamos suas *caudas*. Para entendermos o que é a cauda, veja a seguinte imagem:

#figure(
  image("images/A2/beta-assymetric.png", width: 30%),
  caption: [
    Densidade da distribuição $"Beta"(2,8)$
  ]
)<beta-assymetry>

Perceba que essa distribuição é meio torta, porque analisando sua moda, pra direita dela, a distribuição tem uma certa curvatura, enquanto para seu lado esquerdo, ela parece descer muito reto. Ambos os lados são *caudas*, no entanto, a do lado direito é uma *cauda pesada*, porque ela é bem mais curvada e achatada. Chamamos esse achatamento na cauda direita como *assimetria à direita* (assim como assimetria à esquerda é um achatamento na cauda esquerda)

Só que ver isso no olho é meio complicado, então podemos definir uma medida para nos dizer o quão simétrica uma distribuição é!

#definition([Assimetria])[
  A assimetria de uma variável aleatória $X$ com média $mu$ e variância $sigma^2$ é o *terceiro momento normalizado*
  $
    "Skew"(X) = EE[((X-mu)/sigma)^3]
  $
]

A ideia dessa definição é que, se o valor estiver longe de $0$, isso indica que a distribuição é *assimétrica*. Para pegarmos a ideia do porquê essa definição mede a assimetria, vamos considerar $X$ como uma variável discreta e $(X-mu)\/sigma = Y$, a definição da assimetria ficaria:
$
  "Skew"(X) = sum y^3 PP(X=x)
$

A ideia aqui é que, se os valores de $y$ estiverem muito longe de $0$, então eles vão *crescer muito*, e se não tiver um valor $-y$ que balanceie eles, o resultado do $"skew"$ vai ser puxado para um lado. Pegue por exemplo $X$ podendo assumir os valores ${-2,...,2}$ com probabilidade igual, temos então:
$
  mu = EE[X] = (-2 - 1 + 0 + 1 + 2)/5 = 0
$
$
  sigma^2 = EE[(X - mu)^2] = ((-2)^2 + (-1)^2 + 0^2 + 1^2 + 2^2)/5 = (4 + 1 + 0 + 1 + 4)/5 = 2    \

  sigma = sqrt(2)
$

Como $mu = 0$, temos $y = (x - mu)/sigma = x/sqrt(2)$, e então
$
  "Skew"(X)
  &= sum_x ((x - mu)/sigma)^3 PP(X = x) \
  &= 1/5 dot 1/(sqrt(2))^3 (
    (-2)^3 + (-1)^3 + 0^3 + 1^3 + 2^3
  ) \
  &= 1/(10 sqrt(2)) (-8 - 1 + 0 + 1 + 8) \
  &= 1/(10 sqrt(2)) dot 0 = 0
$

Como deu $0$, isso mostra que a distribuição é *simétrica*, veja como fica a PMF dessa variável em um gráfico:

#figure(
  image("images/A2/skew-x-pmf-symmetric.png", width: 70%),
  caption: [
    PMF da variável aleatória $X in {-2,...,2}$ com probabilidade uniformemente distribuida. Os pontos verdes são os pares ordenados $(x, PP(X=x))$
  ]
)

No entanto, vamos supor que o valor $1$ tem uma probabilidade maior que os outros valores, vamos dar para $X$ a seguinte distribuição:
$
  PP(X=x) = cases(
    0.4 -> x = 1,
    0.15 "caso contrário"
  )
$

veja como fica o gráfico da PMF

#figure(
  image("images/A2/skew-x-pmf-asymmetric.png"),
  caption: [
    Gráfico da PMF da variável $X in {-2,...,2}$ com distribuição $PP(X=1)=0.4$ e $PP(X=x)=0.15$ cas contrário. Os pontos vermelhos são os pares ordenados $(x, PP(X=x))$ e a linha verde é a média da distribuição
  ]
)<skew-x-pmf-assymetric>

Essa distribuição é claramente assimétrica por conta do pico que se tem em $X=1$, vejamos como a medida que definimos se comporta com isso:

$
  mu = (-2)(0.15) + (-1)(0.15) + 0(0.15) + 1(0.4) + 2(0.15) = 0.25
$
$
  sigma^2 &= EE[X^2] - mu^2   \
  
  &= (4 dot 0.15 + 1 dot 0.15 + 0 + 1 dot 0.4 + 4 dot 0.15) - 0.25^2    \
  
  &= 1.75 - 0.0625    \
  
  &= 1.6875   \
$
$
  sigma = sqrt(1.6875) approx 1.299, quad sigma^3 approx 2.192
$

Como $sigma$ é constante, ele sai da soma:
$
  "Skew"(X) = 1/sigma^3 sum_x (x - mu)^3 PP(X=x)    \
  
  (-2.25)^3 (0.15) + (-1.25)^3 (0.15) + (-0.25)^3 (0.15) + (0.75)^3 (0.4) + (1.75)^3 (0.15) \

  approx -1.709 - 0.293 - 0.002 + 0.169 + 0.804 \

  = -1.031
$
$
  "Skew"(X) approx (-1.031)/2.192 approx -0.47
$

O Skew ficou negativo, indicando uma *assimetria à esquerda*, ou seja, o lado esquerdo tem uma *cauda* na distribuição mais pesada. Outro exemplo de assimetria é o da @beta-assymetry no início dessa seção.

Perceba também que na medida $"Skew"$ nós subtraímos a média da variável para que ela sempre fique centrada em $0$. Lembrando que a média é o valor mais provável. Pegue por exemplo a distribuição $cal(N)(-2,1)$ e $cal(N)(2,1)$, sabemos que a distribuição normal *é* simétrica, no entanto, se não subtrairmos a média, ambas dariam um valor de assimetria *diferente*, para evitar isso, nós subtraímos a média das distribuições.

#figure(
  image("images/A2/normal-2-and-minus-2.png", width: 70%),
  caption: [A linha em azul é a densidade de $cal(N)(-2,1)$ e a vermelha é a densidade de $cal(N)(2,1)$]
)

Veja como ambas são simétricas, só que veja o que aconteceria com o valor da variável sem a subtração das médias. Escreva $X = m + Z$ com $Z ~ cal(N)(0,1)$, temos que:
$
  EE[Z] = 0, quad EE[Z^2] = 1, quad EE[Z^3] = 0.
$
$
  EE[(X/sigma)^3] &= EE[X^3]    \
  &= EE[(m + Z)^3] \
  &= m^3 + 3 m^2 EE[Z] + 3 m EE[Z^2] + EE[Z^3] \
  &= m^3 + 3m
$
$
  m = 2: quad 2^3 + 3 dot 2 = 14, quad quad m = -2: quad (-2)^3 + 3 dot (-2) = -14
$

Ou seja, ambas são simétricas, mas sem a subtração, ambas dariam valores distintos de $"Skew"$.

Nós também dividimos pelo desvio padrão para *remover a dependência de escala*. Imagine que temos um problema onde definimos uma variável aleatória medida em milímetros. Se fizéssemos o seu $"Skew"$ *sem dividir pelo desvio padrão*, e o resultado fosse, por exemplo, $100$, que parece uma assimetria muito grande! No entanto, se pegássemos a mesma variável, mas transformada para metros, isso seria o equivalente a $0.1$ metros! Para evitar esses problemas de escala, nós *dividímos* pelo desvio padrão.

Dado todo esse contexto, agora podemos fazer uma *definição formal* da simetria de uma distribuição

#definition([Assimetria de uma Distriuição])[
  Dizemos que $X$ é uma variável aleatória com *distribuição simétrica em $mu$* quando a distribuição de $X - mu$ é igual a de $mu - X$
]

Com essa definição, conseguimos pegar uma propriedade muito interessante dessas distribuições!

#theorem([Valor de $mu$])[
  Se $X$ é simétrica em $mu$, então $EE[X] = mu$
]
#proof[
  $
    EE[X-mu] = EE[mu-X]   \

    EE[X]-mu = mu - EE[X]   \

    2 EE[X] = 2 mu    \

    EE[X] = mu
  $
]

#theorem([Equivalência da média e da moda])[
  Se $X$ é simétrica, então $EE[X]$ é, além de sua média, sua *mediana*
]
#proof[
  Pela simetria:
  $
    PP(X-mu<=0) = PP(mu - X <= 0) <=> PP(X<=mu) = PP(X>=mu)   \
    
    <=> PP(X<=mu) = PP(X>=mu) = 1/2
  $
]

A ideia é que isso mostra formalmente que, quando a distribuição é simétrica, se vocẽ analisa a média, é como se a distribuição pro lado direito fosse o lado esquerdo só que espelhado! Analise novamente a @beta-assymetry, perceba como a média e a mediana são *diferentes*, reforçando a *assimetria*

#theorem()[
  Sejas $X$ uma variável aleatória com fdp $f_X (x)$, então $X$ é *simétria em $mu$*, e somente se, $f_X (x) = f_X (2mu + x) space forall x$
]
#proof[
  Para a ida, assuma que $X$ é simétrica em $mu$ e defina $F_X$ com a fda de $X$. Temos então que:
  $
    F_X (x) &= PP(X-mu <= x - mu)   \
    
    &= PP(mu - X<= x-mu)    \
    
    &= PP(X >= 2 mu - x)    \
    
    &= 1 - F_X (2mu - x)
  $
  tirando a derivada em ambos os lados, temos que $f_X (x) = f_X (2mu - x)$

  Para a volta, suponha que $f_X (x) = f_X (2mu + x) space forall x$. Temos então:
  $
    PP(X - mu <= t) &= integral_(-infinity)^(mu + t) f_X (x) dif t    \

    &= integral_(-infinity)^(mu + t) f_X (2mu - x) dif t    \

    &= integral_(mu - t)^infinity f_X (w) dif w   \

    &= PP(mu - X <= t)
  $
]

Algo muito interessante que podemos ver é a relação dessa propriedade de *simetria* com os *momentos ímpares* de uma distribuição!

#theorem([Momentos centrais ímpares de distribuições simétricas])[
  Deixe que $X$ seja uma variável aleatória com distribuição simétrica em $mu$. Temos então que para qualquer *número ímpar* $m$, temos que
  $
    EE[(X-mu)^m] = 0 "se o momento for bem definido"
  $
]
#proof[
  $
    EE[(X-mu)^m] = EE[(mu-X)^m]
  $
  como $m$ é ímpar:
  $
    EE[(X-mu)^m] = (-1)^m EE[(X-mu)^m]    \

    EE[(X-mu)^m] = -EE[(X-mu)^m]    \

    <=> EE[(X-mu)^m] = 0
  $
]

Justamente por conta dessa propriedade que escolhemos o *terceiro momento normalizado* para ser nossa medida de simetria!

== Peso das Caudas
Comentamos antes sobre as distribuições poderem ter caudas muito pesadas e visualizar isso pelas suas pdfs, mas será que tem uma forma de *medir* isso? É aí que entra a medida da *kurtosis*

#definition([Kurtosis])[
  A kurtosis de uma variável aleatória $X$ com média $mu$ e variância $sigma^2$ é o *quarto momento normalizado* menos $3$
  $
    "Kurt"(X) = EE[((X-mu)/sigma)^4] - 3
  $
]

Antes de falar o porquê diabos existe aquele $-3$, vamos entender como essa medida checa o peso das caudas. A centralização, como já comentado antes, faz com que os valores *comuns* (próximos da média) fiquem próximos de $0$, ou seja, eles *não vão contribuir na soma final*, já os valores mais longes, vão contribuir mais (já que vão ser elevados à quarta potência). Já a divisão pelo desvio padrão serve para remover qualquer tipo de escala. Isso é legal, mas essa medida deixa em aberto se $0$ é um valor alto, ou se é baixo, se é neutro etc. Precisamos de uma *distribuição para comparação*, e é aí que entra a *normal padrão*, que é a $cal(N)(0,1)$. Não vamos entrar em detalhes, mas fazendo os cálculos, seu quarto momento normalizado dá $3$! Então colocamos $-3$ na fórmula para que seu $"Kurt"$ seja $0$.

Dessa forma, altos valores de $"Kurt"$ indicam que valores outliers (os incomuns) bem mais comuns do que se comparados com uma $cal(N)(0,1)$. Se o valor for abaixo de $0$, então em comparação com a normal, os outliers são bem menos comuns.

== Funções Geradoras de Momentos
Eu falei anterioremente que momentos são como retratos falados de uma distribuição, mas retratos falados não são sempre precisos, e agora? É aqui que introduzimos o que podemos chamar de *RG de uma distribuição*, sua *função geradora de momentos*.

#definition([Função Geradora de Momentos])[
  A *função geradora de momentos* de uma variável aleatória $X$ é a seguinte função de $t$:
  $
    M_X (t) = EE[e^(t dot X)]
  $
  se essa esperança estiver bem definida dentro do domínio de $X$, do contrário, a função geradora *não existe*.
]

Vale ressaltar que, aqui, $t$ não possui uma *interpretação*, é meramente uma ferramenta matemática.

#example([FGM de uma Geométrica])[
  Se $X ~ "Geom"(p)$, então
  $
    M_X (t) &= EE[e^(t dot X)]    \

    &= sum^infinity_(k=0) e^(t k) (1-p)^k p   \

    &= p sum^infinity_(k=0) (q e^t)^k   \

    &= p / (1 - q e^t)
  $
]

#example([FGM de uma Uniforme])[
  Seja $U ~ "Unif"(a,b)$, então
  $
    M_U (t) &= EE[e^(t dot U)]    \

    &= integral_a^b e^(t x) 1/(b-a) dif x   \

    &= 1/(b-a) integral_a^b e^(t x) dif x   \

    &= (e^(t b) - e^(t a))/t(b-a)
  $
]

#example([FGM de uma Normal])[
  Seja $X ~ cal(N)(mu, sigma^2)$, então
  $
    M_X (t) &= EE[e^(t dot X)]    \

    &= integral_(-infinity)^infinity e^(t x) 1/(sqrt(2 pi) sigma) e^(-(x-mu)^2/(2 sigma^2)) dif x   \

    &= e^(mu t + (sigma^2 t^2)/2)
  $
]<normal-mgf>

Mas por que chamamos de *função geradora de momentos*? A resposta vem no próximo teorema!

#theorem([Codificação de Momentos])[
  Dada a FGM $M_X (t)$ de uma variável aleatória $X$, temos que o $n$-ésimo momento de $X$ é dado por
  $
    EE[X^n] = (dif^n M_X)/(dif t^n) (0)
  $
]
#proof[
  $
    M_X (t) = EE[e^(t dot X)] = EE[sum^infinity_(n=0) (t^n)/(n!) X^n]    \

    = sum^infinity_(n=0) (t^n)/(n!) EE[X^n]
  $
  Lembrando a expansão de Taylor de $M_X (t)$ em torno de $0$:
  $
    M_X (t) = sum^infinity_(n=0) (dif^n M_X)/(dif t^n) (0) (t^n)/(n!)
  $
  ou seja:
  $
    (dif^n M_X)/(dif t^n) (0) = EE[X^n]
  $
]

Interessante, mas isso ainda não explica *como* essa função serve de RG pra uma distribuição.

#theorem([Determinação de Distribuição])[
  A FGM de uma variável aleatória $X$ determina a distribuição de $X$, ou seja, se duas variáveis aleatórias $X$ e $Y$ possuem a mesma FGM, então elas possuem a mesma distribuição.
]<fgm-determination>

A demonstração desse teorema não cabe no escopo desse resumo, no entanto, vale dizer que ela será *muito útil* no futuro.

#theorem[
  Se $X$ e $Y$ são independentes, então
  $
    M_(X+Y) (t) = M_X (t) dot M_Y (t)
  $
]<fgm-of-independent-sum>
#proof[
  $
    M_(X+Y) (t) &= EE[e^(t(X+Y))]    \

    &= EE[e^(t X) e^(t Y)]    \

    &= EE[e^(t X)] dot EE[e^(t Y)]    \

    &= M_X (t) dot M_Y (t)
  $
]

#theorem[
  Se $X$ tem FGM $M_X (t)$, então $a X + b$ tem FGM
  $
    M_(a X + b) (t) = e^(b t) dot M_X (a t)
  $
]<fgm-of-linear-transformation>
#proof[
  $
    M_(a X + b) (t) &= EE[e^(t(a X + b))]    \

    &= EE[e^(b t) e^(a t X)]    \

    &= e^(b t) dot EE[e^(a t X)]    \

    &= e^(b t) dot M_X (a t)
  $
]

Com essa propriedade, conseguimos mostrar uma outra propriedade interessante das normais: a soma de variáveis aleatórias normais independentes também é uma variável aleatória normal.

#theorem([Soma de Normais])[
  Se $X ~ cal(N)(mu_X, sigma_X^2)$ e $Y ~ cal(N)(mu_Y, sigma_Y^2)$ são independentes, então
  $
    alpha X + beta Y ~ cal(N)(alpha mu_X + beta mu_Y, alpha^2 sigma_X^2 + beta^2 sigma_Y^2)
  $
]<sum-of-normals>
#proof[
  Sabendo que a FGM de uma normal é $M_X (t) = e^(mu t + (sigma^2 t^2)/2)$ pelo @normal-mgf, temos que:
  $
    M_(alpha X + beta Y) (t) &= M_X (alpha t) M_Y (beta t)  \

    &= exp{mu_X alpha t + (sigma_X^2 (alpha t)^2)/2} exp{mu_Y beta t + (sigma_Y^2 (beta t)^2)/2}    \

    &= exp{(alpha mu_X + beta mu_Y) t + (alpha^2 sigma_X^2 + beta^2 sigma_Y^2) t^2/2}
  $
]

No entanto, a função geradora de momentos não é a única função que *codifica* os momentos de uma distribuição. Existe também a *função característica*. Essa é mais forte, pois a *geradora de momentos* tem a limitação de não existir para algumas distribuições, enquanto a *função característica* sempre existe.

#definition([Função Característica])[
  Dada uma variável aleatória $X$, a *função característica* de $X$ é a seguinte função de $t$:
  $
    psi_X (t) = EE[e^(i t X)] quad i = sqrt(-1)
  $
]<characteristic-function>

Outra função que também caracteriza a distribuição de uma variável aleatória é a chamada *função geradora de probabilidade*.

#definition([Função Geradora de Probabilidade])[
  Dada uma v.a discreta inteira não-negativa com função de massa $p_k = PP(X=k)$, a função geradora de probabilidade de $X$ é a seguinte função de $t$:
  $
    EE[t^k] = sum^infinity_(k=0) p_k t^k
  $
]

#theorem[
  Sejam $X$ e $Y$ variáveis aleatórias discretas inteiras não-negativas com funções geradoras de probabilidade $g_X (t)$ e $g_Y (t)$, e supondo que $g_X (t) = g_Y (t) space forall t in (-a,a)$ com $a in (0,1)$, então $X$ e $Y$ têm a mesma distribuição e sua função de massa pode ser obtida como:
  $
    PP(X=k) = p_k = ((dif^k g_X)/(dif t^k) (0))/ k!
  $
]

#pagebreak()

#align(center+horizon)[
  = Introdução à Inferência Estatística
]

#pagebreak()

== Introdução
A inferência estatística é nada mais que um nome bonito para *chutar com base em algo*. A ideia da inferência estatística é que, com base em uma amostra de dados, podemos tirar algumas *conclusões* sobre a população que gerou esses dados. Por exemplo, se eu tenho uma amostra de $100$ pessoas, e $60$ delas são mulheres, posso inferir que a população tem $60\%$ de mulheres (é uma inferência besta, mas da pra pegar a ideia). A inferência estatística é muito utilizada em pesquisas de opinião, pesquisas de mercado, estudos científicos, entre outros.

Nesse capítulo, nós vamos abordar alguns conceitos fundamentais da inferência estatística, mas sempre mantendo em um nível introdutório (não é a toa que temos uma matéria própria para essa área, se quiser ver o resumo, veja #link("https://github.com/Holy-Emapian-Scripture/holy-emapian-scripture/tree/main/4%20semestre/Infer%C3%AAncia%20Estat%C3%ADstica/Recaps", "Resumo de Inferência Estatística"))

== Amostras e Momentos Amostrais
Dentro da inferência estatística, sempre trabalhamos com um *conjunto de dados*, o problema é que esse conjunto de dados é só uma *parte* da população que queremos analisar. Por exemplo, se queremos fazer uma inferência sobre o pessoal do Ceará, é *muito difícil* analisar *todo mundo do Ceará*, então pegamos uma *parte* das pessoas e trabalhamos em cima apenas dessa parcela. Nesse nosso cenário, o pessoal do Ceará é a *população*, e a parcela que pegamos é a *amostra*. A ideia da inferência estatística é que, com base na amostra, podemos inferir algumas coisas sobre a população.

#figure(
  image("images/A2/population-and-sample.png", width: 70%),
  caption: [Ilustração de população e amostra]
)

Vamos trabalhar em cima desse exemplo do pessoal do Ceará. Vamos supor que a gente quer fazer algum tipo de resultado em cima da *altura do pessoal do ceará*. A gente pode definir essa altura como uma variável aleatória $X$ com uma distribuição. Vamos definir, de antemão, $X ~ cal(N)(mu, sigma^2)$, mas não vamos definir $mu$ e $sigma^2$ e vamos assumir que *não sabemos* seus valores.

Agora suponha que a gente tem um dataset com $n$ valores, cada valor representando uma altura diferente de uma pessoa do Ceará. Vamos chamar esses valores de $X_1, X_2, ..., X_n$. Esses valores são *observações*. Cada valor sozinho é uma *variável aleatória* também, já que cada uma representa a altura de uma pessoa diferente, só que todos seguem a *mesma distribuição* $cal(N)(mu, sigma^2)$ e *são independentes* (a altura do Seu Osvaldo não afeta a do Seu Joaquim). Por isso, podemos dizer que $X_1, X_2, ..., X_n$ são *variáveis aleatórias independentes e identicamente distribuídas* (i.i.d.) com distribuição $cal(N)(mu, sigma^2)$.

A primeira pergunta que podemos fazer é: _"Será que tem alguma forma de obter uma aproximação para a média $mu$ da variável que a gente tem?"_. E sim, nós temos! A forma mais intuitiva que podemos pensar é tirar uma *média aritmética* dos valores que temos, ou seja:
$
  overline(X) = 1/n sum^n_(i=1) X_i
$

#definition([Momento Amostral])[
  Sejam $X_1,...,X_n$ variáveis aleatórias i.i.d. O *momento amostral* de ordem $k$ é definido como:
  $
    M_k = 1/n sum^n_(i=1) X_i^k
  $
]

Pela definição acima, a média amostral (que definimos como $overline(X)$) é o *primeiro momento amostral*. Podemos agora tentar definir uma aproximação para a variância $sigma^2$ da variável que a gente tem. A forma mais intuitiva que podemos pensar é tirar uma *média aritmética* dos quadrados das diferenças entre cada valor e a média amostral, ou seja:
$
  S_n^2 = 1/n sum^n_(i=1) (X_i - overline(X))^2
$

Vamos mostrar depois que essa aproximação é *tendenciosa*, ou seja, ela *não dá uma aproximação tão boa da variância*, e a aproximação que realmente dá uma boa aproximação da variância é a seguinte:
$
  S^2 = 1/(n-1) sum^n_(i=1) (X_i - overline(X))^2
$

O que? Por quê? Antes de entrarmos nos detalhes matemáticos, precisamos fazer algumas definições e teoremas.

== Estimação de Parâmetros
Parâmetros nada mais são que valores que trazem algum tipo de informação sobre uma distribuição. No exemplo de antes, $mu$ e $sigma^2$ são *parâmetros* da distribuição normal. No entanto, a gente vai usar a nomenclatura $theta$ pra representar um *parâmetro qualquer*. A ideia que estávamos seguindo antes é *estimar* um valor para $theta$ e, para isso, criamos um *estimador*

#definition([Estimadores])[
  Um estimador $hat(theta)$ de um parâemtro $theta$ é uma função das observações da amostra, isto é, uma variável aleatória
  $
    hat(theta) = g(X_1,...,X_n)
  $
]

Pegando essa definição e olhando o que fizemos com $overline(X)$, veja que ela é nada mais que uma função das observações, nesse caso em específico, uma média aritmética das observações. Um estimador é *qualquer* função das observações, então isso daqui:
$
  g(X_1,...,X_n) = X_1 dot X_2 dot ... dot X_n
$
também é um estimador, agora se ele estima o parâmetro $theta$ de forma boa ou ruim é outra história. Justamente dessa ideia surge a pergunta: _"Quando que eu sei que meu estimador presta?"_

#definition([Estimadores Não-Viezados])[
  Um estimador $hat(theta)$ é não-viezado quando
  $
    EE[hat(theta)] = theta
  $
]

A ideia é que, na média, o meu estimador vai se aproximar do valor real do parâmetro. Também podemos medir o *quanto* que meu estimador difere do valor real do parâmetro, e para isso, definimos o *viezamento* do estimador.

#definition([Viés de um Estimador])[
  O viés de um estimador $hat(theta)$ é definido como
  $
    "Bias"(hat(theta)) = EE[hat(theta)] - theta
  $
]

Trazendo esse conceito, conseguimos mostrar que $overline(X)$ é um *bom estimador* da média de $X$ e $S_n^2$ *não é um bom estimador* da variância de $X$.

#theorem([Não-Viezamento da Média Amostral])[
  Seja $X_1,...,X_n$ variáveis aleatórias i.i.d. com média $mu$ e variância $sigma^2$. Então, a média amostral $overline(X)$ é um estimador não-viezado da média $mu$.
]
#proof[
  $
    EE[space overline(X) space] &= EE[1/n sum^n_(i=1) X_i]    \

    &= 1/n sum^n_(i=1) EE[X_i]    \

    &= 1/n sum^n_(i=1) mu    \

    &= 1/n dot n mu = mu
  $
]

#theorem([Viezamento da Variância Amostral])[
  Seja $X_1,...,X_n$ variáveis aleatórias i.i.d. com média $mu$ e variância $sigma^2$. Então, a variância amostral $S_n^2$ é um estimador *viezado* da variância $sigma^2$, e temos que
  $
    EE[S_n^2] = (n-1)/n sigma^2
  $
]
#proof[
  $
    EE[S_n^2] &= EE[1/n sum^n_(i=1) (X_i - overline(X))^2]    \

    &= 1/n sum^n_(i=1) EE[(X_i - overline(X))^2]    \

    &= 1/n sum^n_(i=1) (VV[X_i - overline(X)] + (underbrace(EE[X_i - overline(X)], 0))^2)    \

    &= 1/n sum^n_(i=1) VV[X_i - overline(X)]    \
  $

  Precisamos então entender qual é o valor de $VV[X_i - overline(X)]$. Sem perca de generalidade, vamos analisar $i=1$
  $
    VV[X_1 - overline(X)] &= VV[X_1 - 1/n sum^n_(i=1) X_i]    \

    &= VV[((n-1)X_1 - X_2 - ... - X_n)/n]    \

    &= 1/n^2 VV[(n-1)X_1 - X_2 - ... - X_n]    \

    &= ((n-1)^2 VV[X_1] + VV[X_2] + ... + VV[X_n])/n^2    \

    &= ((n-1)^2 sigma^2 + (n-1) sigma^2)/n^2    \

    &= ((n-1)^2 + (n-1)) sigma^2/n^2    \

    &= (n^2 - 2n + 1 + n - 1)/n^2 sigma^2    \

    &= (n^2 - n)/n^2 sigma^2    \

    &= (n-1)/n sigma^2
  $
]

#theorem([Não-Viezamento da Variância Populacional])[
  Seja $X_1,...,X_n$ variáveis aleatórias i.i.d. com média $mu$ e variância $sigma^2$. Então, a variância populacional $S^2$ é um estimador não-viezado da variância $sigma^2$.
  $
    EE[S^2] = sigma^2
  $
]
#proof[
  Sendo
  $
    S^2 = 1/(n-1) sum^n_(i=1) (X_i - overline(X))^2
  $
  podemos reescrever como
  $
    S^2 = n/(n-1) S_n^2   \

    => EE[S^2] = n/(n-1) EE[S_n^2] = n/(n-1) (n-1)/n sigma^2 = sigma^2
  $
]

Perceba que nos teoremas que enunciei, *nenhum deles diz que $X$ tem que ser normal*, ou seja, essas propriedades valem para *qualquer distribuição* (incluindo, no nosso caso, a distribuição normal para as alturas do pessoal do Ceará).

Ao mesmo tempo, será que não existe algum cenário que a gente possa escolher $S_n^2$? Afinal, se não fosse, eu nem taria perdendo meu tempo falando sobre esse estimador. E sim, existe! O ponto é que $S_n^2$ é um estimador *viezado*, mas ele é *mais eficiente* que $S^2$, ou seja, ele tem uma *variância menor*.

#definition([Eficiência de um Estimador])[
  Dados dois estimadores $hat(theta)_1$ e $hat(theta)_2$, dizemos que $hat(theta)_1$ é *mais eficiente* que $hat(theta)_2$ se
  $
    VV[hat(theta)_1] <= VV[hat(theta)_2]
  $
]

A ideia é que eu quero que meu estimador, ao mesmo tempo que seja não-viezado, não fique oscilando demais em volta do valor real do parâmetro. Pegando $S_n^2$, por exemplo, mesmo ele sendo viezado, os pontos ficam mais bem comportados perto do valor $(n-1)/n sigma^2$ do que $S^2$ fica de $sigma^2$.

#theorem([Eficiência de $S_n^2$])[
  Seja $X_1,...,X_n$ variáveis aleatórias i.i.d. com média $mu$ e variância $sigma^2$. Então, a variância amostral $S_n^2$ é *mais eficiente* que a variância populacional $S^2$, ou seja
  $
    VV[S_n^2] <= VV[S^2]
  $
]

Não vou colocar a demonstração aqui, ela não é complexa ou difícil, só exige bastante paciência e manipulações algébricas mesmo.

== Lei dos Grandes Números
Tudo bem, mas mesmo que o teorema diga que $EE[overline(X)] = mu$, isso não significa que $overline(X)$ será sempre igual a $mu$, e como ela é uma variável aleatória, o que garante que em algum caso específico ela não vai ser *muito* diferente de $mu$? É aí que entra a *Lei dos Grandes Números*

#theorem([Lei dos Grandes Números Forte])[
  A média amostral $overline(X)$ converge para a média real $mu=EE[X]$ conforme $n->infinity$, ou seja
  $
    PP(lim_(n->infinity) overline(X) = mu) = 1
  $
]

A demonstração desse teorema é complexa e não cabe no escopo desse resumo, mas o que ele diz é que, se eu pegar uma amostra grande o suficiente, a média amostral vai ser *muito próxima* da média real da população. Ou seja, quanto maior a amostra, mais confiável é a nossa estimativa.

Também existe uma versão *fraca* da Lei dos Grandes Números, mas antes de enunciar, vamos apenas demonstrar uma propriedade importante na demonstração da Lei dos Grandes Números Fraca

#theorem([Variância da Média Amostral])[
  A variância da média amostral $overline(X)$ é dada por
  $
    VV[overline(X)] = sigma^2/n
  $
]<sample-mean-variance>
#proof[
  $
    VV[overline(X)] &= VV[1/n sum^n_(i=1) X_i]    \

    &= 1/n^2 VV[sum^n_(i=1) X_i]    \

    &= 1/n^2 sum^n_(i=1) VV[X_i]    \

    &= 1/n^2 sum^n_(i=1) sigma^2    \

    &= 1/n^2 dot n sigma^2 = sigma^2/n
  $
]

#theorem([Lei dos Grandes Números Fraca])[
  A média amostral $overline(X)$ converge em probabilidade para a média real $mu=EE[X]$ conforme $n->infinity$, ou seja
  $
    lim_(n->infinity) PP(|overline(X) - mu| > epsilon) = 0, quad forall epsilon > 0
  $
  Tendo que $X$ tem média e variância finitas.
]
#proof[
  Usando a desigualdade de chebyshev, temos que
  $
    PP(|overline(X) - mu| > epsilon) <= VV[overline(X)] / epsilon^2
  $
  Substituindo a variância da média amostral (@sample-mean-variance), obtemos
  $
    PP(|overline(X) - mu| > epsilon) <= (sigma^2/n) / epsilon^2 = sigma^2 / (n epsilon^2)
  $
  Quando $n->infinity$, o lado direito converge para zero, ou seja,
  $
    lim_(n->infinity) PP(|overline(X) - mu| > epsilon) = 0
  $
]

#corollary()[
  Suponha que $X$ é uma realização de *Bernoulli* com probabilidade $p$ e $overline(X)$ é a proporção de sucessos em $n$ ensaios. Temos então que:
  $
    PP(|overline(X) - p| > epsilon) -> 0 quad n->infinity quad forall epsilon > 0
  $
  Ou seja, a proporção de sucessos converge para a probabilidade real de sucesso conforme o número de ensaios aumenta. É daí que vem a ideia de que para pegar a probabilidade de um evento, basta fazer
  $
    p = ("numero de sucessos")/("espaço amostral")
  $
]

== Teorema Central do Limite
Uma coisa que você deve ter percebido até o momento (ou se você já viu alguma coisa sobre inferência estatística antes) é o quanto a distribuição normal é amada. Eu comentei no início sobre suas propriedades boas, como simetria, soma de variáveis normais dar uma normal (ainda vamos enunciar essa propriedade), e também o fato de que ela é *muito comum* na natureza. Perai, comum na natureza? De onde que vem essa informação? É aí que entra o Teorema Central do Limite, que é um dos teoremas mais importantes da estatística.

#theorem([Teorema Central do Limite])[
  Seja $X_1,...,X_n$ variáveis aleatórias i.i.d. com média $mu$ e variância $sigma^2$. Então, a distribuição da média amostral $overline(X)$ converge para uma distribuição normal conforme $n->infinity$, ou seja
  $
    sigma (overline(X) - mu)/sqrt(n) -> cal(N)(0,1) quad n->infinity
  $
]
#proof[
  Aqui vamos assuimir que $X_j$ tem função geradora de momentos bem definida, mas o teorema vale mesmo que não tenha. Seja então $M(t) = EE[e^(t X_j)]$ e, sem perca de generalidade, vamos assumir que $mu=0$ e $sigma^2=1$. Temos então:
  $
    M(0) = 1 quad M'(0) = mu = 0 quad M''(0) = sigma^2 = 1
  $
  Queremos mostrar que a função geradora de momentos de $sqrt(n) overline(X)$ converge para a função geradora de momentos de uma normal padrão, ou seja, $e^(t^2/2)$. Temos então:
  $
    M_(sqrt(n) overline(X))(t) &= EE[exp{t (X_1+...+X_n)/sqrt(n)}]    \

    &= product_(j=1)^n EE[exp{t X_j/sqrt(n)}]    \

    &= (M(t/sqrt(n)))^n
  $
  Se fizermos $n->infinity$, temos a indeterminação $1^infinity$, então vamos aplicar o $log$ e tirar o limite
  $
    lim_(n->infinity) n log(M(t/sqrt(n)))
  $
  aplicando a substituição $y = 1/sqrt(n)$, temos que
  $
    lim_(n->infinity) n log(M(t/sqrt(n))) &= lim_(y->0) log(M(t y))/y^2   \

    &= lim_(y->0) (t M'(t y))/(2 y M(t y)) wide "L'Hopital"   \

    &= t / 2 lim_(y->0) (M'(t y)) / y wide M(t y) -> 1   \

    &= t^2 / 2 lim_(y->0) M''(t y) / y wide "L'Hopital"   \

    &= t^2/2
  $
  ou seja
  $
    (M(t/sqrt(n)))^n -> e^(t^2/2) quad n->infinity
  $
  logo, pela @fgm-determination, temos que
  $
    sqrt(n) (overline(X) - mu)/sigma -> cal(N)(0,1) quad n->infinity
  $
]

Ou seja, *independente da distribuição de $X_j$*, a média amostral $overline(X)$ vai convergir para uma distribuição normal conforme o tamanho da amostra aumenta.

#figure(
  image("images/A2/tcl.png", width: 100%),
  caption: [Simulação do Teorema Central do Limite com $X_j ~ "Exp"(1)$ e $n in {1,2,5,1000}$]
)

== Histórias
Até o momento, a gente discutiu só sobre a soma de normais e demonstrou utilizando da função geradora de momentos. No entanto, a soma de variáveis aleatórias também pode dar origem a outras distribuições e algumas delas são bem intuitivas e vamos demonstrar utilizando de histórias.

#theorem([Soma de Bernoullis])[
  Seja $X_1,...,X_n$ variáveis aleatórias i.i.d. com distribuição Bernoulli com parâmetro $p$. Então, a soma $X_1 + ... + X_n$ tem distribuição Binomial com parâmetros $n$ e $p$, ou seja
  $
    X_1 + ... + X_n ~ "Bin"(n,p)
  $
]<bernoulli-sum>
#proof[
  Imagine um experimento que eu vou lançar uma moeda $n$ vezes e a cada lançamento eu vou dizer se ele foi cara ou não. Eu chamo o resultado do $i$-ésimo lançamento de $X_i$, que é uma variável aleatória Bernoulli com parâmetro $p$ (onde $p$ é a probabilidade de cair cara. Em uma moeda justa, $p=1\/2$). A soma $X_1 + ... + X_n$ é o número de caras que eu obtive nos $n$ lançamentos, e isso é exatamente o que a distribuição Binomial modela. Portanto, a soma de $n$ variáveis aleatórias Bernoulli independentes com parâmetro $p$ tem distribuição Binomial com parâmetros $n$ e $p$.
]

#theorem([Soma de Binomiais])[
  Seja $X_1,...,X_n$ variáveis aleatórias i.i.d. com distribuição Binomial com parâmetros $m$ e $p$. Então, a soma $X_1 + ... + X_n$ tem distribuição Binomial com parâmetros $n m$ e $p$, ou seja
  $
    X_1 + ... + X_n ~ "Bin"(n m,p)
  $
]
#proof[
  Aqui, basta nós reescrevermos cada $X_i$ como $sum_(j=1)^m II[j]$ onde $II[j]$ é uma variável aleatória Bernoulli com parâmetro $p$. Ou seja
  $
    X_1 + ... + X_n = sum_(i=1)^n sum_(j=1)^m II[j] = sum_(k=1)^(n m) II[k]
  $
  que pelo @bernoulli-sum, nos dá uma distribuição Binomial com parâmetros $n m$ e $p$.
]

#theorem([Soma de Geométricas])[
  Seja $X_1,...,X_n$ variáveis aleatórias i.i.d. com distribuição Geométrica com parâmetro $p$. Então, a soma $X_1 + ... + X_n$ tem distribuição Negativa Binomial com parâmetros $n$ e $p$, ou seja
  $
    X_1 + ... + X_n ~ "NegBin"(n,p)
  $
]
#proof[
  Se a distribuição geométrica conta a quantidade de fracassos até o primeiro sucesso, podemos rearranjar o cenário como $X_i$ representando a quantidade de fracassos desde o $i-1$-ésimo sucesso até o $i$-ésimo sucesso. Ou seja, a soma $X_1 + ... + X_n$ representa a quantidade de fracassos até o $n$-ésimo sucesso, que é exatamente o que a distribuição Negativa Binomial modela.
]

#theorem([Soma de Binomiais Negativas])[
  Seja $X_1,...,X_n$ variáveis aleatórias i.i.d. com distribuição Negativa Binomial com parâmetros $m$ e $p$. Então, a soma $X_1 + ... + X_n$ tem distribuição Negativa Binomial com parâmetros $n m$ e $p$, ou seja
  $
    X_1 + ... + X_n ~ "NegBin"(n m,p)
  $
]
#proof[
  $X_1$ representa a quantidade de fracassos até o $m$-ésimo sucesso, então $X_i$ representa a quantidade de fracassos desde o $(i-1)m$-ésimo sucesso até o $i m$-ésimo sucesso. Ou seja, a soma $X_1 + ... + X_n$ representa a quantidade de fracassos até o $n m$-ésimo sucesso, que é exatamente o que a distribuição Negativa Binomial modela.
]

#theorem([Soma de Poissons])[
  Seja $X_1,...,X_n$ variáveis aleatórias i.i.d. com distribuição Poisson com parâmetro $lambda$. Então, a soma $X_1 + ... + X_n$ tem distribuição Poisson com parâmetro $n lambda$, ou seja
  $
    X_1 + ... + X_n ~ "Poisson"(n lambda)
  $
]
#proof[
  Sabemos que cada variável conta quantas vezes um evento ocorreu dentro de um intervalo de tempo com média de eventos $lambda$, no entanto, para cada variável ser independente, elas tem que avaliar intervalos de tempo diferentes, mas de mesmo tamanho. Isso indica que, se cada variável analisasse um intervalo de tamanho $t$, por exemplo, a soma das variáveis analisaria um intervalo de tamanho $n t$, e como a média de eventos é proporcional ao tamanho do intervalo, a soma das variáveis teria uma média de eventos $n lambda$. Logo, a soma das variáveis tem distribuição Poisson com parâmetro $n lambda$.
]

#theorem([Soma de Exponenciais])[
  Seja $X_1,...,X_n$ variáveis aleatórias i.i.d. com distribuição Exponencial com parâmetro $lambda$. Então, a soma $X_1 + ... + X_n$ tem distribuição $Gamma$ com parâmetros $n$ e $lambda$, ou seja
  $
    X_1 + ... + X_n ~ Gamma(n,lambda)
  $
]
#proof[
  Cada variável representa a chance de um evento *não ter ocorrido* até um momento $t$, então a soma das variáveis representa a chance de um evento *não ter ocorrido* até o momento $n t$, e como a distribuição Gamma modela o tempo até o $n$-ésimo evento, temos que a soma das variáveis tem distribuição Gamma com parâmetros $n$ e $lambda$.
]

#theorem([Soma de Gammas])[
  Seja $X_1,...,X_n$ variáveis aleatórias i.i.d. com distribuição Gamma com parâmetros $alpha$ e $lambda$. Então, a soma $X_1 + ... + X_n$ tem distribuição Gamma com parâmetros $n alpha$ e $lambda$, ou seja
  $
    X_1 + ... + X_n ~ Gamma(n alpha,lambda)
  $
]
#proof[
  Cada variável representa a chance de $alpha$ eventos *não terem ocorrido* até o momento $t$, então a soma das variáveis representa a chance de um evento *não ter ocorrido* até o momento $n t$ com $n alpha$ eventos, e como a distribuição Gamma modela o tempo até o $alpha$-ésimo evento, temos que a soma das variáveis tem distribuição Gamma com parâmetros $n alpha$ e $lambda$.
]

== Estimadores Consistentes
Dado todo esse contexto em inferência, podemos agora abordar uma outra categoria interessante de estimadores, que são os *estimadores consistentes*. A ideia é que, conforme o tamanho da amostra aumenta, o estimador vai se aproximando do valor real do parâmetro, mas não necessariamente na média, como é o caso dos estimadores não-viezados.

#definition([Estimador Consistente])[
  Um(a sequência de) estimador(es) $hat(theta)$ é consistente para um parâmetro $theta$ quando
  $
    lim_(n->infinity) PP(|hat(theta) - theta| > epsilon) = 0, quad forall epsilon > 0
  $
]

Um bom exemplo de aplicação é a Lei dos Grandes números Fraca, que diz que a média amostral $overline(X)$ é um estimador consistente da média real $mu$.

#theorem[
  Se $lim_(n->infinity) "Bias"(hat(theta)) = 0$ e $lim_(n->infinity) VV[hat(theta)] = 0$ então $hat(theta)$ é consistente.
]
#proof[
  Para o caso de $hat(theta)$ ser não-viezado, vejamos a desigualdade de chebyshev
  $
    0 <= PP(|hat(theta) - theta| > epsilon) <= VV[hat(theta)] / epsilon^2
  $
  como $epsilon$ é fixo e $lim_(n->infinity) VV[hat(theta)] = 0$, temos pelo teorema do confronto que
  $
    lim_(n->infinity) PP(|hat(theta) - theta| > epsilon) = 0
  $

  Já para o caso de $hat(theta)$ ser viezado, temos que pela desigualdade triangular:
  $
    |hat(theta) - theta| <= |hat(theta) - EE[hat(theta)]| + |EE[hat(theta)] - theta| = |hat(theta) - EE[hat(theta)]| + |"Bias"(hat(theta))|
  $
  portanto, tomando $epsilon < |hat(theta)-theta|$ temos $epsilon - |"Bias"(hat(theta))| < |hat(theta) - EE[hat(theta)]|$, logo
  $
    0 <= PP(|hat(theta) - theta| > epsilon) <= PP(|hat(theta) - EE[hat(theta)]| > epsilon - |"Bias"(hat(theta))|)
  $
  sabemos que $"Bias"(hat(theta)) -> 0$ quando $n -> infinity$, logo, podemos escolher $n$ grande o suficiente para que $|"Bias"(hat(theta))| < epsilon\/2$. Com isso temos
  $
    0 <= PP(|hat(theta) - theta| > epsilon) <= PP(|hat(theta) - EE[hat(theta)]| > epsilon/2)
  $
  só que a desigualdade da direita vai para $0$ pois $epsilon$ vai para $0$, logo, pelo teorema do confronto
  $
    lim_(n->infinity) PP(|hat(theta) - theta| > epsilon) = 0
  $
]
