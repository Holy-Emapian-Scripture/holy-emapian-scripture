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

  João Pedro Jerônimo e Eduardo Adame
]

#align(horizon + center)[
  #text(17pt)[
    Aprendizado de Máquina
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

#align(center + horizon)[
  = Problema de Aprendizagem
]

#pagebreak()

== Introdução
Em aprendizado supervisionado, o objetivo principal é criar uma aproximação $h : cal(X) -> cal(Y)$ para uma função $f : cal(X) -> cal(Y)$ a partir de amostras $D = {(x_n,y_n)}^N_(n=1)$, onde cada exemplo de treinamento é uma amostra independente proveniente de $PP_(x,y)$ e $y_n$ é uma observação (possivelmente ruidosa) de $f(x_n)$. No caso de regressão, poderíamos usar vários métodos distintos para construir $h$. Alguns exemplos que já vimos são $k$-NN, regressão linear e redes neurais RBF. Além disso, podemos alterar drasticamente o comportamento desses modelos alterando hiper-parâmetros. Isso nos leva às duas perguntas estruturantes desse capítulo:
  1. Qual é a melhor classe de modelos (e.g., regressão linear, rede RBF) para cada problema?
  2. Como escolher escolher os melhores híper-parâmetros para cada classe de modelos?

== Dilema viés-variância
De maneira geral, aprendemos $h$ usando o conjunto de treino $D$ com $N$ amostras (i.e., $|D| = N$), mas queremos que $h$ apresente boa performance em novas observações de $x ~ PP_x$. Em outras palavras, gostaríamos de um modelo que minimiza uma função de perda $cal(l)$ média $EE_x [cal(l)(h(x),f(x))]$. Esse valor é comumente chamado de erro de generalização.

Para a seguinte discussão, assuma que $cal(l)$ é o erro quadrático — i.e., $cal(l)(y, hat(y)) = (y - hat(y))^2$. Portanto o erro de generalização é dado por $EE_x [(h(x) - f(x) - epsilon)^2]$ ($epsilon$ é um ruído de *média $0$*). Como $h$ é o resultado de um processo de aprendizado, ele depende diretamente dos exemplos em $D$. Por exemplo, se estamos fazendo regressão linear, $h$ pode ser obtida aplicando via máxima verossimilhança. No entanto, podemos analisar $h$ de maneira mais geral, sem se prender aos valores específicos em $D$. Para tal, calculamos o valor esperado do erro tratando $D$ como uma variável aleatória. Isto é, calculamos uma média ponderada sobre todos os possíveis bancos de dado de tamanho $N$ — com pesos dados por $PP_(x,y)$. Usando a linearidade do operador de esperança e a independência de $D$ e $x$, segue que:
$
  EE_(x, D, epsilon) [(h_D (x) - f(x) - epsilon)^2] &= EE_x [EE_(D, epsilon) [(h_D(x) - f(x) - epsilon)^2]]    \
  
  &= EE_x [EE_D [(h_D (x) - f(x))^2] + EE_epsilon [epsilon^2]]   \

  &= EE_x [VV_D [h_D (x)]] + EE_x [(EE_D [h_D (x)] - f(x))^2] + EE_epsilon [epsilon^2]   \
$

Como isso muda nossa vida? Na maioria das aplicações, temos pouca informação sobre $f$. Nesse caso, nosso primeiro instinto talvez fosse escolher um método capaz de gerar aproximações arbitrariamente intrincadas. No entanto, métodos mais flexíveis costumam estar associados à uma maior variância no processo de aprendizado, o que influencia negativamente a performance esperada para novos dados de entrada. Por outro lado, métodos simples como regressão linear possuem baixa variância, mas podem apresentar alto viés caso f não possa ser bem aproximada por um (hiper-)plano. Em suma, não existe uma bala de prata. Precisamos de protocolos empíricos bem definidos para escolher o método mais adequado para cada situação.



#pagebreak()

#align(center + horizon)[
  = Diferenciação Automática
]

#pagebreak()

== Introdução
Aposto que, se você é alguém que, como eu, sempre teve interesse de ver esses algoritmos de machine learning e implementar eles do $0$, sentiu alguma dificuldade principalmente quando a sua implementação envolvia o cálculo de algum gradiente (principalmente algum gradiente difícil). Calcular o gradiente de uma função $g : RR^D -> RR$ com relação a $x in RR^D$ é uma tarefa que pode ser extremamente trabalhosa, especialmente quando $g$ é uma função complexa, e justamente essa tarefa complexa é a base fundamental pra que nossas máquinas possam aprender.

Existem, essencialmente, $4$ formas de se calcular o gradiente de uma rede neural.

1. Derivar as expressões analiticamente e implementá-las manualmente via software. Essa abordagem é extremamente trabalhosa, propensa a erros e não escalável para funções complexas. (Particularmente, exatamente o que eu sempre tentava fazer). Não só isso, mas as implementações dessas alternativas envolvem montar funções distintas para o forward pass e o backward pass, o que torna o processo ainda mais trabalhoso.

2. Outro método é calcular o gradiente de forma aproximada:
  $
    (partial f) / (partial x) approx (f(x + h) - f(x)) / (h) wide h approx 0
  $
  ele está bastante sujetio à erros numéricos, mas esse não é o principal problema, mas sim que ele escala muito mal com o tamanho da rede neural, mas ele é muito útil para verificar se a implementação do gradiente está correta (já que ele utiliza apenas o forward pass da rede neural).

3. O terceiro método é o *symbolic differentiation*, que consiste em derivar a função simbolicamente e depois implementá-la. Essa abordagem é mais escalável do que a primeira, mas ainda assim pode ser trabalhosa e propensa a erros, especialmente para funções complexas. Por exemplo, considere uma função $f(x) = u(x) dot v(x)$, 
  $
    (partial f) / (partial x) = (partial u) / (partial x) dot v + u dot (partial v) / (partial x)
  $
  e se $u$ e $v$ forem funções complexas, a derivada de $f$ pode se tornar extremamente complicada. Além disso, o symbolic differentiation pode gerar expressões redundantes, o que pode levar a uma implementação ineficiente.

4. O quarto e último método é o *automatic differentiation*, que é o método mais eficiente e escalável para calcular gradientes de funções complexas. Ele é baseado na regra da cadeia e na decomposição da função em operações elementares, permitindo calcular o gradiente de forma eficiente e precisa. Além disso, ele permite calcular o gradiente de funções complexas sem a necessidade de derivar manualmente as expressões analiticamente.

== Diferenciação Automática forward-mode
Considere a seguinte função:
$
  f(x_1, x_2) = x_1 x_2 + e^(x_1 x_2) - sin(x_2)
$<funcao-exemplo-diferenciacao-automatica-forward>
quando implementado em código, podemos decompor a função em operações elementares que podem ser visualizadas em grafo

#figure(
  image("images/automatic-diff-forward.png", width: 80%),
  caption: [
    Grafo de computação da função @funcao-exemplo-diferenciacao-automatica-forward
  ]
)

essas operações são chamadas de _evaluation trace_
$
  &v_1 = x_1   \
  &v_2 = x_2   \
  &v_3 = x_1 x_2   \
  &v_4 = sin(x_2)   \
  &v_5 = e^(v_3)   \
  &v_6 = v_3 - v_4   \
  &v_7 = v_5 + v_6   \
$

Agora suponha que precisamos calcular o gradiente $(partial f) / (partial x_1)$. Nós definimos a *variável tangente* como $accent(v, dot)_i = (partial v_i) / (partial x_1)$. Podemos calcular essa variável automaticamente com a regra da cadeia:
$
  accent(v, dot)_i = (partial v_i)/(partial x_1) = sum_(j in "pa"(v_i)) (partial v_i)/(partial v_j) dot (partial v_j) / (partial x_1) = sum_(j in "pa"(v_i)) (partial v_i)/(partial v_j) dot accent(v, dot)_j
$
onde $"pa"(v_i)$ é o conjunto de pais de $v_i$ no grafo de computação. Por exemplo, para $v_3 = x_1 x_2$, temos que $"pa"(v_3) = {v_1, v_2}$. Resolvendo de acordo com a equação acima, obtemos os valores de $accent(v, dot)_i$ para cada $v_i$:
$
  accent(v, dot)_1 &= 1   \
  accent(v, dot)_2 &= 0   \
  accent(v, dot)_3 &= v_1 accent(v, dot)_2 + v_2 accent(v, dot)_1   \
  accent(v, dot)_4 &= cos(v_2) accent(v, dot)_2   \
  accent(v, dot)_5 &= e^(v_3) accent(v, dot)_3   \
  accent(v, dot)_6 &= accent(v, dot)_3 - accent(v, dot)_4   \
  accent(v, dot)_7 &= accent(v, dot)_5 + accent(v, dot)_6   \
$

Podemos resumir a *diferenciação automática* para este exemplo da seguinte forma:

Primeiro, escrevemos um código para implementar a avaliação das *variáveis primais* (*primal variables*), dadas pelas equações (8.50) a (8.56). As equações associadas e o código correspondente para avaliar as *variáveis tangentes* (*tangent variables*), dadas pelas equações (8.58) a (8.64), são gerados automaticamente.

Para calcular a derivada ($(partial f) / (partial x_1)$), fornecemos valores específicos para ($x_1$) e ($x_2$), e então o código executa as equações primais e tangentes, avaliando numericamente, em sequência, os pares ($(v_i, accent(v, dot)_i)$) até obtermos ($(accent(v, dot)_5)$), que é a derivada desejada.

Agora considere o cenário onde temos uma função vetorial, onde a segunda saída é dada por:
$
  f_2 (x_1, x_2) = (x_1 x_2 - sin(x_2)) exp(x_1 x_2)
$<funcao-exemplo-diferenciacao-automatica-forward-multidimensional>

#figure(
  image("images/automatic-diff-forward-multidimensional.png", width: 80%),
  caption: [
    Grafo de computação da função @funcao-exemplo-diferenciacao-automatica-forward e @funcao-exemplo-diferenciacao-automatica-forward-multidimensional
  ]
)

Se quisermos calcular $(partial f_2) / (partial x_1)$, conseguimos fazer isso no mesmo forward pass do cálculo de $(partial f_1) / (partial x_1)$, apenas adicionando mais equações para as *variáveis primais* e *variáveis tangentes* correspondentes a $f_2$. No entanto, se quisermos calcular $(partial f_1) / (partial x_2)$, precisamos fazer um novo forward pass, pois a variável tangente $accent(v, dot)_i$ depende da variável de entrada que estamos diferenciando. Portanto, no geral, se temos uma função com $D$ inputs e $K$ outputs, então um único forward pass produz apenas uma coluna da matriz jacobiana $K times D$
$
  J = mat(
    (partial f_1)/(partial x_1), ..., (partial f_1)/(partial x_D);
    dots.v, dots.v, dots.v;
    (partial f_K)/(partial x_1), ..., (partial f_K)/(partial x_D)
  )
$

A diferenciação automática forward-mode é muito útil pricipalmente em casos onde temos muito mais outputs do que inputs ($K >> D$). Entretanto, no contexto de machine learning, o mais comum é termos uma única função de erro $cal(l) : RR^D -> RR$ que queremos minimizar com relação a milhões de parâmetros em cadeia dentro das redes neurais, então a implementação forward-mode fica ineficiente, para contornar isso, mudamos para outra abordagem

== Diferenciação Automática reverse-mode
Podemos pensar nessa implementação como uma generalização do processo de backpropagation. No modo forward, nós alimentamos cada variável intermediária $v_i$ com varáveis adicionais, nesses casos chamadas de *variáveis adjuntas*, denotadas por $accent(v, -)_i$. Considere novamente uma função de apenas $1$ output na forma $f : RR^D -> RR$. A variável adjunta $accent(v, -)_i$ é definida como:
$
  accent(v, -)_i = (partial f) / (partial v_i)
$

Podemos calcular esse valor automaticamente com a regra da cadeia:
$
  accent(v, -)_i = (partial f) / (partial v_i) = sum_(j in "ch"(v_i)) (partial f) / (partial v_j) dot (partial v_j) / (partial v_i) = sum_(j in "ch"(v_i)) accent(v, -)_j dot (partial v_j) / (partial v_i)
$

onde $"ch"(v_i)$ representa o conjunto de variáveis que dependem de $v_i$ (filhos do nó $v_i$). Considerando novamente o exemplo da função @funcao-exemplo-diferenciacao-automatica-forward, podemos calcular as variáveis adjuntas $accent(v, -)_i$ para cada $v_i$:
$
  accent(v, -)_7 &= 1   \
  accent(v, -)_6 &= accent(v, -)_7   \
  accent(v, -)_5 &= accent(v, -)_7   \
  accent(v, -)_4 &= -accent(v, -)_6   \
  accent(v, -)_3 &= accent(v, -)_5 v_5 + accent(v, -)_6   \
  accent(v, -)_2 &= accent(v, -)_2 v_1 + accent(v, -)_4 cos(v_2)   \
  accent(v, -)_1 &= accent(v, -)_3 v_2
$

Observe que essas equações começam na saída (output) e fluem para trás através do grafo até as entradas (inputs). Mesmo com múltiplas entradas, apenas um único backward pass é necessário para calcular as derivadas.

Para uma função de erro de rede neural, as derivadas de $E$ em relação aos pesos e vieses (biases) são obtidas como as variáveis adjuntas (adjoint variables) correspondentes. Entretanto, se tivermos mais de uma saída, será necessário executar um backward pass separado para cada variável de saída.

O reverse mode costuma exigir mais memória do que o forward mode, porque todas as variáveis primais intermediárias (intermediate primal variables) precisam ser armazenadas para que estejam disponíveis quando for necessário calcular as variáveis adjuntas durante a passagem para trás.

Em contraste, no forward mode, as variáveis primais e tangentes são calculadas conjuntamente durante o forward pass, de modo que as variáveis podem ser descartadas assim que forem utilizadas.

Por isso, em geral, o forward mode também é mais simples de implementar do que o reverse mode.

== Exemplo em código
```python
class SinLayer:
  def forward(self, x):
    self.x = x
    return np.sin(x)
  
  def backward(self, dout):
    dx = dout * np.cos(self.x)
    return dx


class SquaredLayer:
  def forward(self, x):
    self.x = x
    return x ** 2
  
  def backward(self, dout):
    dx = dout * 2 * self.x
    return dx


class ModuleList:
  def __init__(self, layers = None):
    self.layers = layers or []
  
  def forward(self, x):
    for layer in self.layers:
      x = layer.forward(x)
    return x
  
  def backward(self, dout):
    for layer in reversed(self.layers):
      dout = layer.backward(dout)
    return dout

import numpy as np

class SinLayer:
    def forward(self, x):
        self.x = x
        return np.sin(x)

    def backward(self, dout):
        return dout * np.cos(self.x)


class SquaredLayer:
    def forward(self, x):
        self.x = x
        return x ** 2

    def backward(self, dout):
        return dout * 2 * self.x


class ModuleList:
    def __init__(self, layers=None):
        self.layers = layers or []

    def forward(self, x):
        for layer in self.layers:
            x = layer.forward(x)
        return x

    def backward(self, dout=1):
        for layer in reversed(self.layers):
            dout = layer.backward(dout)
        return dout


# Função f representando sin^2(x)
f = ModuleList([
    SinLayer(),
    SquaredLayer()
])

x = 2

y = f.forward(x)
dy = f.backward()

print(y)   # 0.8268218104...
print(dy)  # -0.7568024953...
```


#pagebreak()

#align(center + horizon)[
  = Processos Gaussianos
]

#pagebreak()

== Revisitando a priori Gaussiana
Como discutimos anteriormente, prioris gaussianas são extremamente populares em modelos Bayesianos para regressão. Uma escolha comum, por exemplo, é colocar uma priori isotrópica $N(0, c I)$ sobre o vetor de pesos $theta$. Nesse caso, a priori sobre $theta$ também induz implicitamente uma priori sobre $f(X') = X' theta$ para qualquer $X' in RR^(N' times (D+1))$ e $N' in NN^+$. Mais especificamente, como $f(X')$ é uma transformação linear de variáveis Gaussianas, essa priori é Gaussiana com vetor de médias $mu(X')$ e matriz de covariância $Sigma(X', X')$ dados por:
$
  mu(X') &= EE_theta [X' theta] = X' EE_theta [theta] = 0   \

  Sigma(X', X') &= EE_theta [(X' theta - 0)(X' theta - 0)^T] = c X' X'^T
$

Com essas observações em mente, podemos abstrair $theta$ totalmente do nosso processo de aprendizado usando a seguinte priori sobre os valores de $f$:
$
  f(X') ~ N(0, Sigma(X', X')) space forall X' in RR^(N' times (D+1)), space N' in NN^+
$<priori-gp>
que é uma instância específica de um processo estocástico conhecido como *processo Gaussiano* (Gaussian process, GP). De forma geral, $(f(x))_(x in cal(X))$ define um processo Gaussiano se qualquer vetor $[f(x_1), ..., f(x_N)]^T$ com $x_1, ..., x_N in cal(X)$ segue uma distribuição normal multivariada.

#definition([Processo Gaussiano])[
  Seja $cal(X)$ um espaço de entradas. Dizemos que $(f(x))_(x in cal(X))$ é um processo Gaussiano se, para qualquer conjunto finito de pontos $x_1, ..., x_N in cal(X)$, o vetor $bold(f) = [f(x_1), ..., f(x_N)]^T$ segue uma distribuição normal multivariada.
]

É importante ressaltar que a matriz de covariância $Sigma(X', X')$ é proporcional à matriz Gramiana $K$ (de produtos internos) dos vetores linha de $X'$, i.e., $K_(i j) = x'_i dot x'_j$, onde $x'_i$ e $x'_j$ denotam os vetores nas linhas $i$ e $j$ de $X'$, respectivamente. Além disso, incorporar uma função de expansão de base $Phi$ no modelo da Equação @priori-gp apenas implica em redefinir as entradas de $K$ como $K_(i j) = k(x'_i, x'_j) = Phi(x'_i) dot Phi(x'_j)$. Em outras palavras, nosso GP sobre $f$ pode ser completamente caracterizado por uma função de produto interno generalizada $k$ — também conhecida como *função de kernel*. Por simplicidade notacional, denotaremos que $f$ segue uma priori de GP como $f ~ "GP"(0, k)$. Nesse capítulo, assumiremos que a média de $f$ é zero a priori; no entanto, seria possível utilizar uma função de média arbitrária $mu(dot)$ com poucas alterações nos nossos desenvolvimentos.

Do ponto de vista de interpretação, funções de kernel nos permitem diretamente expressar como regularidades no espaço de entrada devem ser refletidas no espaço de saída. Além disso, existem casos em que $Phi$ é computacionalmente intratável, mas seu kernel correspondente tem forma simples. Por exemplo, o kernel exponencial quadrático (ou Gaussiano), dado por $k(x, x') = exp{-||x - x'||_2^2 / (2 gamma^2)}$ é gerado a partir de uma expansão de base "infinita" — veja a Seção 4.2 do livro texto de #link("https://gaussianprocess.org/gpml/chapters/RW.pdf", [Rasmussen e Williams (2006)]) para mais detalhes.

=== Funções de kernel comuns
Na literatura de GPs, existe uma variedade de funções de kernel criadas para modelar fenômenos distintos. No entanto, alguns kernels são extremamente populares, como:

1. *Exponencial quadrático* (ou Gaussiano):
$
  k(x, x') = e^(-||x - x'||_2^2 / (2 gamma^2))
$
onde $gamma^2$ é um hiperparâmetro que controla a suavidade da função de kernel;

2. *Racional quadrático*:
$
  k(x, x') = sigma^2 (1 + (||x - x'||_2^2) / (2 alpha gamma^2))^(-alpha)
$
que corresponde a uma soma ponderada de kernels exponenciais quadráticos com diferentes larguras de banda;

3. *Periódico*:
$
  k(x, x') = e^(-2 gamma^(-2) sin^2(pi ||x - x'||_2 / p))
$
que tem natureza periódica, com período $p$.

=== Construindo funções de kernel
A família das funções de kernel é fechada por um número de operações. Isto é, é possível manipular um kernel $k$ de várias maneiras diferentes e ainda assim obter um kernel válido. Isso é extremamente útil em cenários em que precisamos, e.g., combinar propriedades de diferentes funções de kernel para refletir um fenômeno. Por exemplo, as seguintes operações resultam em kernels válidos:

1. Multiplicação por constante $c > 0$: $k'(x, x') = c k(x, x')$;
2. Produto: $k'(x, x') = k_1(x, x') k_2(x, x')$;
3. Soma: $k'(x, x') = k_1(x, x') + k_2(x, x')$;
4. Exponenciação: $k'(x, x') = e^(k_1(x, x'))$;
5. Multiplicação por função escalar avaliada em $x$ e $x'$: $k'(x, x') = f(x) f(x') k(x, x')$.

== GPs para regressão
Em problemas de regressão, é comum que a variável de resposta $y_n$ para a entrada $x_n$ seja observada com algum ruído. Seguindo o capítulo de regressão linear, suponha que $y = g(x) = f(x) + epsilon$ com $epsilon ~ N(0, sigma^2)$. Note que isso é equivalente a dizer que $y|x ~ N(f(x), sigma^2)$; portanto, podemos descrever um modelo qualquer de regressão com priori GP como:
$
  y|f, x &~ N(f(x), sigma^2)   \
  f &~ "GP"(0, k)
$<modelo-gp-regressao>

Como é de costume, estamos interessados em usar o modelo acima e o conjunto de treino $D = {(x_n, y_n)}_(n=1)^N$ para fazer predições para, e.g., a variável de resposta $y^*$ relativa a um novo vetor de atributos $x^*$. Em outras palavras, queremos avaliar $p(y^*|x^*, x_1, y_1, ..., x_N, y_N)$. No entanto, existe um detalhe no modelo acima que facilitará nossa vida: a nossa combinação de priori e verossimilhança induz um processo Gaussiano sobre $g$. Mais especificamente, para qualquer $X' in RR^(M times D)$, $g(X')$ pode ser descrito como uma soma de duas variáveis aleatórias Gaussianas: $f(X')$ e um vetor $M$-dimensional $epsilon$ com distribuição $N(0, sigma^2 I)$. Portanto, temos que $g(X') ~ N(0, k(X', X') + sigma^2 I)$.

Tomando $X' = mat(x_1^T; dots.v; x_N^T; (x^*)^T)$, segue que:
$
  mat(
    y^*;
    y_1;
    dots.v;
    y_N
  ) ~ N(
    mat(0; 0; dots.v; 0),
    mat(
      k(x^*, x^*) + sigma^2, k(x^*, x_1), ..., k(x^*, x_N);
      k(x_1, x^*), k(x_1, x_1) + sigma^2, ..., k(x_1, x_N);
      dots.v, dots.v, dots.v, dots.v;
      k(x_N, x^*), k(x_N, x_1), ..., k(x_N, x_N) + sigma^2
    )
  )
$
onde o lado direito está implicitamente condicionado nas entradas $x_1, ..., x_N$ e $x^*$. Portanto, podemos obter a distribuição $p(y^*|x^*, x_1, y_1, ..., x_N, y_N)$ simplesmente condicionando a Gaussiana acima nos valores observados $y_1, ..., y_N$, i.e., $p(y^*|x^*, x_1, y_1, ..., x_N, y_N) = N(mu^*, S^*)$ com parâmetros $mu^*$, $S^*$ dados por:
$
  mu^* &= k(x^*, X) (k(X, X) + sigma^2 I)^(-1) y   \

  S^* &= k(x^*, x^*) + sigma^2 - k(x^*, X) (k(X, X) + sigma^2 I)^(-1) k(x^*, X)^T
$<predicao-gp>
onde $X$ é a matriz com dados de treinamento e $y$ é o vetor de suas respectivas respostas.

#block(
  width: 100%,
  fill: rgb("#c5f7fd"),
  inset: 1em,
  stroke: 1.5pt + rgb("#066875"),
  radius: 5pt
)[
  *Interpretação de $mu^*$*: Uma observação interessante é que $mu^*$ é, essencialmente, uma combinação linear das respostas em $y$. Finalmente, vale ressaltar que $sigma^2$ é comumente tratado como um hiperparâmetro, que podemos escolher com auxílio de um conjunto de validação.
]

=== Escolhendo os parâmetros do kernel
Já sabemos como construir um GP simples para regressão. No entanto, não discutimos como escolher os parâmetros da nossa função de kernel (e.g., a largura de banda $gamma$ do kernel Gaussiano). Como fazer isso? Na literatura de GPs, a saída comum é maximizar a esperança da verossimilhança sob a nossa priori, i.e., $p(y_1, ..., y_N | x_1, ..., x_N) = EE_(f ~ "GP"(0,k)) [N(y | f(X), sigma^2 I)]$. Mais concretamente, denotando de maneira genérica os parâmetros da função de kernel por $omega$, os parâmetros ótimos podem ser calculados como:
$
  hat(omega) &= "argmax"_(omega in Omega) log p(y_1, ..., y_N | x_1, ..., x_N)   \

  &= "argmax"_(omega in Omega) log N(y | 0, k(X, X) + sigma^2 I)   \

  &= "argmax"_(omega in Omega) {-1/2 log det(k(X, X) + sigma^2 I) - 1/2 y^T (k(X, X) + sigma^2 I)^(-1) y}
$<evidencia-gp>

O procedimento descrito acima é comumente conhecido como *type II maximum likelihood*, *maximização da verossimilhança marginal* e *maximização da evidência* (note que estamos maximizando o denominador da regra de Bayes). Vale ressaltar que, ao contrário de MLE para regressão linear e logística, o problema acima costuma não ser convexo em $omega$. Por isso, é ideal conduzir otimização multi-start — e.g., rodando SGD usando diferentes pontos iniciais e escolhendo o melhor ótimo local obtido.

#block(
  width: 100%,
  fill: rgb("#c5f7fd"),
  inset: 1em,
  stroke: 1.5pt + rgb("#066875"),
  radius: 5pt
)[
  *Estimando $sigma^2$*: Note também que o procedimento que descrevemos assume que o ruído observacional $sigma^2$ é uma constante. Nesse caso, poderíamos estimar os parâmetros do kernel para cada valor de $sigma^2$ usando o conjunto de treino e escolher o $sigma^2$ que resulta na maior evidência. Outra opção é otimizar $sigma^2$ juntamente com $omega$, i.e.:
  $
    hat(sigma)^2, hat(omega) = "argmax"_(omega in Omega, sigma in RR) {-1/2 log det(k(X, X) + sigma^2 I) - 1/2 y^T (k(X, X) + sigma^2 I)^(-1) y}
  $
  No entanto, otimizar $sigma^2$ e $omega$ juntos pode tornar nosso processo de aprendizado instável. Para aliviar esse problema, a comunidade de GPs em ML costuma usar algumas heurísticas de inicialização. A heurística mais comum consiste em fixar (a priori) a razão $r^2$ entre a variância da verossimilhança e da priori. Assumindo que nosso kernel é da forma $k = c^2 k'$, o primeiro passo é inicializar $c$ com a variância das saídas de treinamento $y_1, ..., y_N$. Subsequentemente, inicializamos o ruído observacional $sigma^2$ com $c^2 / r^2$. Nesse contexto, repetimos o processo de otimização para diferentes valores de $r^2$ e escolhemos o resultado que leva ao melhor ótimo local.
]

#linebreak()
== GPs para classificação
Para classificações, vamos reformular como as saídas se comportam. Dessa vez, assumimos que
$
  y_i | f_i, x_i ~ "Bernoulli"(sigma(f_i (x_i)))
$
para simplificar notação, vou definir $sigma_i = sigma(f_i (x_i))$. Nós vamos aproximar $p(y|f, X)$ usando a aproximação de Laplace ou métodos de amostragem e depois achar a preditiva posteriori $p(y^*|X, y, x^*)$. Primeiro vamos achar a forma da verossimilhança
$
  p(y_n|f_n, x_n) = sigma_n^(y_n) (1 - sigma_n)^(1 - y_n) => p(y|f, X) = product_(n=1)^N sigma_n^(y_n) (1 - sigma_n)^(1 - y_n)
$
agora, vamos escrever a posteriori de $f$ dado $X$ e $y$ usando Bayes:
$
  p(f|X,y) prop p(y|f,X) p(f|X)
$
escrevendo em forma de $log$ para facilitar as contas
$
  ln p(f|X,y) &= ln p(y|f,X) + ln p(f|X) + C    \

  &= sum_(n=1)^N {y_n ln sigma_n + (1 - y_n) ln (1 - sigma_n)} - 1/2 f(x)^T K^(-1) f(x) + C   \
$

Agora podemos derivar para conseguir achar a moda $m$
$
  partial / (partial f_n) ln p(f|X,y) = y_n (1 - sigma_n) - (1 - y_n) sigma_n - (K^(-1) f(x))_n = 0   \

  => nabla ln p(f|X,y) = y - sigma(f(x)) - K^(-1) f(x) = 0   \
$

essa equação não tem solução analítica, então utilizamos de métodos numéricos para achar a moda $m$ que satisfaz
$
  y - sigma(m) - K^(-1) m = 0
$

Agora, para continuar com a aproximação de Laplace, precisamos achar a matriz Hessiana da posteriori de $f$ dado $X$ e $y$. A matriz Hessiana é dada por
$
  H = nabla^2 ln p(f|X,y) = -W - K^(-1)
$
onde $W$ é uma matriz diagonal com entradas $W_(n n) = sigma_n (1 - sigma_n)$. A aproximação de Laplace nos diz que a posteriori de $f$ dado $X$ e $y$ pode ser aproximada por uma Gaussiana centrada na moda $m$ com covariância $Sigma = -H^(-1) = (K^(-1) + W)^(-1)$. Sabendo que $p(f|X,y) approx cal(N) (m, Sigma)$, temos que:
$
  p(y^*|X,y,x^*) = integral underbrace(p(y^*|f^*), cal(N)(f^* (x^*), sigma^2)) underbrace(p(f^*|X,y,x^*), cal(N)(m', Sigma')) dif f^*
$
$m'$ e $Sigma'$ representam as mesmas contas que fizemos antes, porém adicionando o ponto $x^*$ no conjunto de dados. A integral acima não tem solução analítica, então podemos utilizar métodos de amostragem para aproximar a integral.

#pagebreak()

#align(center + horizon)[
  = Graph Neural Networks
]

#pagebreak()

Toda essa seção é um resumo e escolha dos pontos mais importantes do artigo @introducaoAmigavelGNN. Se você quiser se aprofundar mais no assunto, recomendo fortemente a leitura do artigo original. Um ótimo vídeo para ver antes de ler esse resumo é o vídeo do canal Alex Foo @gnnVideo

== Introdução
Graph neural networks (GNNs) são uma classe de redes neurais projetadas para trabalhar com dados estruturados em grafos. Diferentemente das redes neurais tradicionais, que operam em dados tabulares ou sequenciais, as GNNs são capazes de capturar a complexidade das relações entre os nós de um grafo, permitindo a modelagem de interações complexas e dependências entre os elementos do grafo.

== Notações
Para facilitar a compreensão, vamos definir algumas notações comuns usadas em GNNs:
- $G = (V, E)$: Um grafo onde $V$ é o conjunto de nós e $E$ é o conjunto de arestas.
- $A$: Matriz de adjacência do grafo, onde $A_{i j} = 1$ se houver uma aresta entre os nós $i$ e $j$, e $0$ caso contrário.
- $X$: Matriz de características dos nós, onde cada linha representa as características de um nó. (Por exemplo, $x_i$ pode ser o conjunto *idade*, *peso*, *altura* de uma pessoa representada pelo nó $i$).
- Normalmente, é utilizada a matriz de adjacência normalizada com self loops, dada por $A' = (D+I)^(-1/2) (A+I) (D+I)^(-1/2)$, onde $D$ é a matriz diagonal de grau dos nós e $I$ é a matriz identidade onde $D_(i i) = sum_j A_(i j) = delta(v_i) = "Grau de" v_i$

== Usos de GNNs
*Classificação de nós*. Seja $cal(Y) = {1,...,L}$ um conjunto finito de classes, $G = (V,E)$ um grafo e $V_l subset.eq V$ um subconjunto de nós anotados com classes em $cal(Y)$. Classificacão de nós consiste no problema de classificar os nós em $V_l^c = V \\ V_l$. Como exemplo, sistemas de detecção de fraude na Internet objetivam verificar a legitimidade da identidade de usuários; para isso, esses sistemas binariamente classificam como legítimo ou fraudulento os nós de uma rede de pessoas que interagem com alguma interface on-line. Existem duas diferenças essenciais entre classificação de nós em um grafo e os cenários canônicos de classificação em problemas de aprendizado supervisionado. Primeiro, supomos que o grafo, e logo seus nós/amostras, é inteiramente observado e que apenas não conhecemos as classes de algum subconjunto dos nós; em contraste, métodos convencionais de classificação não permitem a classificação de amostras não observadas durante o treinamento do modelo —i.e., classificação de nós costuma ser uma tarefa transdutiva, enquanto métodos convencionais focam em aprendizado indutivo. Segundo, as amostras em um grafo são intrinsecamente correlacionadas e então descumprem a típica suposição de independência distribucional assumida pelos métodos historicamente relevantes de classificação - como os modelos lineares; essa inconsistência explica a efetiva inutilidade destes métodos à classificação de nós em grafos e, no passado, incentivou o desenvolvimento de procedimentos que incorporam a estrutura correlacional das amostras em seus mecanismos de inferência. Circunstancialmente,
as GNNs exploram a correlação induzida nas amostras pelo seu grafo subjacente e as informações não estruturais para classificar os nós não anotados em um grafo.

*Inferência relacional (predição de aresta)*. Seja $G = (V,E)$ um grafo e suponha que observamos o grafo parcial $hat(G)=(V, hat(E))$ com $hat(E) subset E$; o objetivo da inferência relacional é identificar as arestas (relações) não observadas $E \ hat(E)$. Por exemplo, a estimativa da probabilidade de que um par de indivíduos se conhece em uma mídia social é crucial para aumentar o engajamento dos usuários com a plataforma e corresponde a uma instanciação do problema de inferência relacional. Em outra direção, a descrição de como as diferentes proteínas interagem para permitir o desenvolvimento de um organismo é um dos problemas fundacionais de biologia molecular e é equivalente à predição de arestas no grafo de interação entre proteínas (chamado de interatoma). Enfaticamente, a inferência relacional, como a classificação de nós, transcende as fronteiras dos algoritmos tradicionais de aprendizagem de máquina ao exigir o tratamento de amostras correlacionadas para identificar as arestas prováveis em um espaço combinatoriamente grande de arestas possíveis. Em contraste, as GNNs eficientemente utilizam a topologia da rede e os atributos dos nós para precisamente inferir a existência de arestas de G não observadas em $hat(G)$.

*Classificação e regressão de grafos*. Alguns problemas exigem o tratamento de bases de dados relacionais em que as instâncias são objetos representados como grafos. O químico que almeja enumerar os efeitos colaterais de determinado medicamento, por exemplo, está tipicamente equipado com um conjunto de outros medicamentos com efeitos colaterais metabolicamente reconhecíveis; e cada medicamento é epistemicamente representado por uma estrutura molecular equivalente a um grafo. Esta categoria de problemas de inferência em grafos é a mais similar e receptiva à abordagem tradicional de aprendizagem de máquina; neste caso, cada grafo corresponde a uma amostra independente e presumivelmente identicamente distribuída  as outras. A dificuldade incide na geração de representações vetoriais suficientemente informativas dos grafos para maximizar a eficácia de procedimentos de classificação e de regressão subsequentemente aplicados a estas representações. Notadamente, as redes neurais para grafos naturalmente aprendem representações latentes dos nós que podem ser sucessivamente agregadas e então exploradas em algoritmos de inferência canônicos de aprendizagem de máquina.

#figure(
  image("images/gnn-uses.png"),
  caption: [
    Representação visual de cada um dos três usos de GNNs discutidos
  ],
)

== Passagem de Mensagem
As redes em grafo funcionam de forma que as informações de cada nó são passadas para seus vizinhos, que por sua vez passam as informações para seus vizinhos, e assim por diante. Esse processo é chamado de *passagem de mensagem* (message passing). A passagem de mensagem é um processo iterativo que ocorre em $T$ rodadas, onde $T$ é um hiperparâmetro do modelo. Em cada rodada $t$, cada nó $v$ recebe mensagens de seus vizinhos $cal(N)(v)$ e atualiza seu estado com base nessas mensagens. Podemos dividir o processo aplicado à cada nó como:
$
  m_v^((t)) &= "AGGREGATE"^((t)) ({h_u^((t-1)), forall u in cal(N)(v)}) wide &forall v in V   \

  h_v^((t)) &= "UPDATE"^((t)) (h_v^((t-1)), m_v^((t))) wide &forall v in V
$
de forma que $h_v^((0)) = x_v$

As funções $"AGGREGATE"$ e $"UPDATE"$ são funções que variam dependendo da implementação, de forma que diferentes implementações de GNNs podem ser obtidas. A função $"AGGREGATE"$ é responsável por agregar as informações dos vizinhos de um nó, enquanto a função $"UPDATE"$ é responsável por atualizar o estado do nó com base nas informações agregadas. A escolha dessas funções é crucial para o desempenho da GNN e pode ser feita de várias maneiras, incluindo somas, médias, máximos ou redes neurais.

Podemos reformular de forma mais compacta a passagem de mensagem definindo:
$
  H^((t)) = mat(
    -,h_1^((t)),-;
    ,dots.v,;
    -,h_(|V|)^((t)),-
  )

  \

  M^((t)) = mat(
    -,m_1^((t)),-;
    ,dots.v,;
    -,m_(|V|)^((t)),-
  )
$
então reescrevemos os passos anteriores como
$
  M^((t)) = "AGGREGATE"^((t)) (A, H^((t-1)))   \

  H^((t)) = "UPDATE"^((t)) (H^((t-1)), M^((t)))
$

== Graph Convolutional Network (GCN)
Popularizou as GNNs por sua simplicidade. É um modelo baseado em message-passing, onde a função de agregação é uma média ponderada dos vizinhos de um nó e a função de atualização é uma rede neural simples. A GCN é definida como:
$
  m_v^((t)) &= sum_(u in cal(N)(v)) (h_u^((t-1)))/(sqrt(overline(d)_u overline(d)_v)) wide &forall v in V   \

  h_v^((t)) &= sigma((1/overline(d)_v h_v^((t-1)) +  m_v^((t))) Theta_t) wide &forall v in V
$

onde $Theta_t$ é uma matriz de pesos aprendida durante o treinamento e $overline(d)_v$ é o grau do nó $v$ com self-loops. A função de ativação $sigma$ é geralmente uma função não-linear como ReLU ou sigmoid. Podemos reescrever a GCN de forma matricial como:
$
  H^((t)) = sigma(D^(-1/2) A D^(-1/2) H^((t-1)) Theta_t)
$


#pagebreak()

#align(center+horizon)[
  = Convolutional Neural Networks (CNN)
]

#pagebreak()

== Introdução
Dentro do campo de aprendizado de máquina, redes neurais convolucionais (CNNs) são uma classe de redes neurais artificiais projetadas para processar dados com uma estrutura de grade, como imagens. Elas são inspiradas na organização do córtex visual dos animais e são particularmente eficazes em tarefas de visão computacional, como reconhecimento de objetos, detecção de objetos e segmentação de imagens.

O campo de visão computacional tem sido um dos principais impulsionadores do desenvolvimento de CNNs, com aplicações em reconhecimento facial, análise de imagens médicas, veículos autônomos e muito mais. As CNNs são capazes de aprender automaticamente características hierárquicas dos dados, permitindo que elas capturem padrões complexos e invariantes a transformações, como rotação e escala. Algumas aplicações de machine learning no campo da visão computacional são:
- *Classificação de imagens*: Identificar a categoria a que uma imagem pertence, como classificar fotos de animais em diferentes espécies.
- *Detecção de objetos*: Localizar e identificar objetos específicos dentro de uma imagem, como detectar carros, pedestres ou sinais de trânsito em imagens de ruas.
- *Segmentação de imagens*: Dividir uma imagem em regiões significativas, como segmentar diferentes órgãos em imagens médicas para análise diagnóstica.
- *Reconhecimento facial*: Identificar ou verificar a identidade de uma pessoa com base em sua imagem facial, utilizado em sistemas de segurança e autenticação.
- *Síntese*: Gerar novas imagens a partir de descrições textuais ou de outras imagens, como criar imagens realistas de pessoas ou objetos que não existem.

== Imagens como dados
Podemos interpretar imagens como dados estruturados em uma grade bidimensional, onde cada pixel representa uma unidade de informação. Cada pixel possui valores que representam a intensidade da cor em diferentes canais (como vermelho, verde e azul para imagens RGB). Essa estrutura de grade permite que as CNNs explorem a relação espacial entre os pixels, capturando padrões locais e hierárquicos.
$
  I in RR^(H times W times C)
$
onde $H$, $W$ e $C$ representam a altura, largura e número de canais da imagem, respectivamente. No caso, se a imagem é colorida, $C=3$ e se ela é preto e branco, $C=1$ (O que podemos entender como uma matriz com dimensões $H times W$)

== Filtros
As CNNs são interessantes. Se tentássemos treinar uma rede neural comum usando uma imagem, seria inviável, pois a rede seria MUITO grande. Imagine uma imagem de, por exemplo, $1000 times 1000$ pixels. Se tentássemos treinar uma rede neural comum usando essa imagem, teríamos $1.000.000$ de entradas (uma para cada pixel), além de que se for colorida, seria $3.000.000$. Isso resultaria em uma rede neural com milhões de parâmetros, tornando o treinamento extremamente difícil e propenso a overfitting. Para tentar contornar esse problema, as CNNs utilizam de diversas abordagens para, dentro da arquitetura, capturar propriedades específicas de imagens:
- *Hierarquia*: Elementos em imagens possuem uma hierarquia natural. Por exemplo, uma imagem de um rosto humano pode ser decomposta em partes como olhos, nariz e boca, que por sua vez podem ser decompostas em características mais simples, como bordas e texturas. As CNNs são projetadas para capturar essas hierarquias de características, permitindo que a rede aprenda representações cada vez mais complexas à medida que avança pelas camadas.
- *Localidade*: As CNNs exploram a localidade das imagens, ou seja, a ideia de que pixels próximos uns dos outros estão mais relacionados do que pixels distantes. Isso é feito através do uso de filtros convolucionais, que operam em pequenas regiões da imagem, permitindo que a rede capture padrões locais e invariantes a transformações.
- *Equivariância*: As CNNs são projetadas para serem equivariantes a translações, o que significa que se um objeto na imagem for deslocado, a rede ainda será capaz de reconhecê-lo. Isso é alcançado através do uso de operações de convolução e pooling, que permitem que a rede aprenda características independentes da posição do objeto na imagem.
- *Invariância*: As CNNs também podem ser projetadas para serem invariantes a certas transformações, como rotação e escala. Isso é feito através do uso de técnicas como data augmentation, que aumentam a diversidade do conjunto de treinamento, e camadas de pooling, que reduzem a sensibilidade da rede a pequenas variações na posição e tamanho dos objetos.

=== Capturando Localidade
Por simplicidade, no momento vamos assumir que nossas imagens estão na escala de cinza (são matrizes no $RR^(H times W)$). Queremos, de alguma forma, capturar a localidade das imagens. Intuitivamente, podemos pensar em, de alguma forma, resumir uma região da imagem em um único valor. Por exemplo, podemos pegar uma região de $3 times 3$ pixels e calcular a média dos valores dos pixels dessa região. Isso nos daria um único valor representando a intensidade média da região. No entanto, essa abordagem simples não captura padrões mais complexos, como bordas ou texturas

#figure(
  image("images/locality-cnn.png"),
  caption: [
    Representação visual de como podemos capturar a localidade de uma imagem usando uma região de $3 times 3$ pixels
  ]
)

Uma forma mais interessante que reflete o que fizemos até o momento, é aplicar uma matriz de pesos à esses pixels.
$
  z = "ReLU"(w^T x + w_0)
$
onde $x$ é o vetor de pixels da região, $w$ é o vetor de pesos e $w_0$ é o viés. Essa abordagem permite que a rede aprenda padrões mais complexos, como bordas ou texturas, ao invés de apenas calcular a média da região. Além disso, podemos aplicar diferentes matrizes de pesos a diferentes regiões da imagem, permitindo que a rede aprenda diferentes padrões em diferentes partes da imagem. Esses filtros também são chamados popularmente de *kernels* e são aplicados a toda a imagem, permitindo que a rede aprenda padrões invariantes à posição do objeto na imagem. A operação de aplicar um filtro a uma região da imagem é chamada de *convolução*, e é a base das CNNs.

== Equivariância em Translação
Imagine que estamos tentando identificar um rosto em uma imagem, se o rosto estiver em uma posição diferente na imagem, a rede ainda deve ser capaz de reconhecê-lo. Nossa rede neural precisa ser capaz de capturar essa propriedade, mas como? Se um filtro é capaz de identificar uma borda em uma região da imagem, ele deve ser capaz de identificar a mesma borda em qualquer outra região da imagem. Isso significa que os filtros devem ser aplicados a toda a imagem, permitindo que a rede aprenda padrões invariantes à posição do objeto na imagem. Essa propriedade é chamada de *equivariância em translação*, e é uma das principais vantagens das CNNs em relação às redes neurais tradicionais.

#definition("Feature Map/Convolução")[
  Para uma imagem $I$ com intensidades de pixel $I(j,k)$ e um filtro $K$ com valores $K(l,m)$, a feature map $C$ tem valores de ativação:
  $
    C(j,k) = sum_(l) sum_(m) I(j+l, k+m) K(l,m)
  $
  é comum representar essa operação como $C = I * K$, onde $*$ denota a operação de convolução. A feature map é uma representação da imagem original, onde cada valor de ativação representa a presença de um padrão específico na região correspondente da imagem. Vale também ressaltar que essa operação, mesmo se chamando convolução, difere da convolução matemática tradicional.

  Se $I in RR^(H times W)$ e $K in RR^(h times w)$, então $C in RR^((H-h+1) times (W-w+1))$
]

#figure(
  image("images/convolution-representation.png"),
  caption: [
    Representação visual da operação de convolução, onde a feature map $C$ é obtida aplicando o filtro $K$ à imagem $I$
  ]
)<convolution-representation>

== Padding
Podemos ver da @convolution-representation que a feature map $C$ é menor que a imagem original $I$. Isso ocorre porque a convolução é aplicada apenas às regiões da imagem onde o filtro pode ser completamente sobreposto. Para evitar essa redução de tamanho, podemos aplicar *padding* à imagem original, adicionando uma borda de zeros ao redor da imagem após uma normalização (Assim, o 0 representa o valor médio de pixel da imagem). Isso permite que o filtro seja aplicado a todas as regiões da imagem, incluindo as bordas, resultando em uma feature map do mesmo tamanho que a imagem original. Se minha imagem $I$ tem dimensões $H times W$ e o filtro $K$ tem dimensões $M times M$, então a feature map $C$ terá dimensões $(H-M+1) times (W-M+1)$, se eu aplicar um padding de tamanho $P$, então a feature map $C$ terá dimensões $(H-M+1+2P) times (W-M+1+2P)$. Isso se chama uma *padding válido*. Quando o padding é escolhido de forma que o tamanho da feature map seja o mesmo que o tamanho da imagem original, chamamos de *padding completo* ($P = (M-1)\/2$). O padding é uma técnica importante em CNNs, pois permite que a rede aprenda padrões em todas as regiões da imagem, incluindo as bordas.

#figure(
  image("images/padding.png"),
  caption: [
    Padding de $1$ pixel aplicado à uma imagem $4 times 4$, transformando ela em uma imagem $6 times 6$ com uma borda de zeros ao redor da imagem original
  ]
)

== Convoluções com Stride
Além do padding, outra técnica importante em CNNs é o *stride*, que é o passo. O stride define quantos pixels o filtro se move a cada aplicação da convolução. Por exemplo, se o stride for $1$, o filtro se move um pixel de cada vez, enquanto se o stride for $2$, o filtro se move dois pixels de cada vez. O uso do stride permite que a rede aprenda padrões em diferentes escalas e resoluções, além de reduzir o tamanho da feature map resultante. Se minha imagem $I$ tem dimensões $H times W$ e o filtro $K$ tem dimensões $M times M$, e eu aplico o mesmo passo $S$ tanto verticalmente quanto horizontalmente, e eu apliquei um *padding completo*, então a dimensão do feature map será:
$
  floor((H+2P-M)/S + 1) times floor((W+2P-M)/S + 1)
$


== Convolução Multidimensional
Até o momento, falamos das operações em matrizes bidimensionais ($2$ valores), porém, a maioria das imagem são coloridas, então teríamos 3 matrizes, uma para cada canal de cor. Expandir essa operação para múltiplos canais é relativamente simples. Se minha imagem $I$ tem dimensões $H times W times C$ (altura, largura e quantidade de canais) e o filtro $K$ tem dimensões $M times M times C$, eu vou utilizar cada feature map $M times M$ com seu respectivo canal da imagem, e somar os resultados. A feature map resultante terá dimensões $(H-M+1) times (W-M+1)$, e cada valor de ativação representará a presença de um padrão específico na região correspondente da imagem, considerando todos os canais de cor. Essa operação é chamada de *convolução multidimensional* e é fundamental para o processamento de imagens coloridas em CNNs.

#figure(
  image("images/multidimensional-convolution.png", width: 47%),
  caption: [
    Representação visual da operação de convolução multidimensional
  ]
)

No entanto, essa feature map que formamos, é capaz de detectar apenas um certo padrão de formatos. Por exemplo, ela só pode detectar olhos, mas não pode detectar narizes. Para resolver esse problema, podemos utilizar múltiplos filtros, cada um capaz de detectar um padrão diferente. Dessa forma, dado uma imagem de tamanho $H times W times C$, o filtro agora terá tamanho $M times M times C times C_"OUT"$ onde $C_"OUT"$ é a quantidade de feature maps resultantes. Cada feature map possui seu próprio bias, dessa forma, o número total de parâmetros do modelo será $C_"OUT" (M^2 C + 1)$.

=== Pooling
Nós vimos anteriormente como obter equivariância à translação, porém, em certas aplicações, queremos que a mesma imagem, mesmo que transladada, seja classificada da mesma forma. Para isso, podemos utilizar uma operação chamada *pooling*, que é uma operação de downsampling que reduz a dimensionalidade da feature map, mantendo as informações mais importantes. Existem diferentes tipos de pooling, como *max pooling*, *average pooling* e *global pooling*.

#figure(
  image("images/max-pooling.png"),
  caption: [
    Operação de max-pooling em um feature map $4 times 4$ com uma janela de $2 times 2$ e stride de $2$, resultando em um feature map $2 times 2$. A operação de $max$ pega o valor máximo da janela de pooling
  ]
)<max-pooling>

Seguindo o exemplo da @max-pooling, podemos ver que a operação de pooling reduz a dimensionalidade da feature map, mantendo as informações mais importantes. A operação de pooling é importante em CNNs, pois permite que a rede aprenda padrões invariantes à posição do objeto na imagem, além de reduzir o número de parâmetros do modelo e evitar overfitting. Além de max-pooling, também podemos utilizar *average pooling*, que calcula a média dos valores da janela de pooling, e *global pooling*, que calcula a média ou o máximo de toda a feature map. A escolha do tipo de pooling depende da aplicação e do problema em questão.

== Arquiteturas
Mas como podemos combinar todas essas operações para formar uma rede neural convolucional? A resposta é através de arquiteturas. Uma arquitetura de CNN é composta por várias camadas, cada uma com suas próprias operações de convolução, pooling e funções de ativação. As camadas são organizadas em uma sequência, onde a saída de uma camada é a entrada da próxima camada. As arquiteturas podem variar em profundidade, largura e complexidade, dependendo do problema e da aplicação.

#figure(
  image("images/alex-net.png"),
  caption: [
    Representação visual da arquitetura da AlexNet, uma das primeiras CNNs a alcançar sucesso em tarefas de visão computacional. A AlexNet é composta por várias camadas de convolução, pooling e funções de ativação, além de camadas totalmente conectadas no final
  ]
)

== Otimizações Computacionais
Fizemos algumas definições e teoremas sobre convolução, mas não falamos sobre como implementá-las de forma eficiente. A implementação direta das operações de convolução e pooling pode ser ineficiente, especialmente para imagens grandes e redes profundas. Para melhorar a eficiência computacional, podemos utilizar algumas técnicas. Vamos ver também que essas otimizações não só melhoram o custo computacional, como também ajudam na implementação dos gradientes das operações de convolução.

=== im2col
Temos um problema, na convolução comum, temos:
$
  Y_(i j) = sum_(m=0)^(M-1) sum_(n=0)^(N-1) tilde(X)_(i dot S+m, j dot S+n) K_(m n) + b
$
essa operação já tem complexidade $O(M N)$, e isso é apenas para uma das entradas, tendo em mente que faremos isso para outras $H times W$ entradas, a complexidade sobe para $O(H W M N)$, o que é computacionalmente caro, sem contar que nesse cenário *não estamos falando de múltiplos filtros em paralelo*.  Entretanto, existe uma observação genial que podemos fazer aqui

Considere a imagem *com um único canal*:
$
  X = mat(
    x_(0,0),x_(0,1),x_(0,2),x_(0,3);
    x_(1,0),x_(1,1),x_(1,2),x_(1,3);
    x_(2,0),x_(2,1),x_(2,2),x_(2,3);
    x_(3,0),x_(3,1),x_(3,2),x_(3,3);
  )
$
e um kernel $3 times 3$. Em um stride padrão de $1$, as janelas visitadas são

Primeira:
$
  mat(
    x_(0,0),x_(0,1),x_(0,2);
    x_(1,0),x_(1,1),x_(1,2);
    x_(2,0),x_(2,1),x_(2,2);
  )
$
Segunda:
$
  mat(
    x_(0,1),x_(0,2),x_(0,3);
    x_(1,1),x_(1,2),x_(1,3);
    x_(2,1),x_(2,2),x_(2,3);
  )
$
e assim vai. Se você parar para pensar, eu vou pegar cada valor do meu kernel e multiplicar por cada valor da janela, fazendo realmente uma multiplicação ponto a ponto. Isso é a mesma coisa que eu fazer uma multiplicação de *vetores*, onde o primeiro vetor tem os valores da janela que to olhando da minha matriz e o segundo sendo o vetor com os valores do meu kernel. Veja, vamos transformar cada uma das janelas que vimos em um vetor.

Primeira janela
$
  mat(
    x_(0,0);
    x_(0,1);
    x_(0,2);
    x_(1,0);
    x_(1,1);
    x_(1,2);
    x_(2,0);
    x_(2,1);
    x_(2,2);
  )
$
Segunda janela:
$
  mat(
    x_(0,1);
    x_(0,2);
    x_(0,3);
    x_(1,1);
    x_(1,2);
    x_(1,3);
    x_(2,1);
    x_(2,2);
    x_(2,3);
  )
$
e assim vai com o resto das janelas que o kernel iria pegar na convolução. Então para conseguir o valor de $Y_(1 1)$ agora basta a gente fazer:
$
  mat(
    x_(0,0),
    x_(0,1),
    x_(0,2),
    x_(1,0),
    x_(1,1),
    x_(1,2),
    x_(2,0),
    x_(2,1),
    x_(2,2),
  )

  mat(
    k_(0,0);
    k_(0,1);
    k_(0,2);
    k_(1,0);
    k_(1,1);
    k_(1,2);
    k_(2,0);
    k_(2,1);
    k_(2,2);
  ) + b
$

Legal! Isso me permite então transformar a convolução em uma *multiplicação de matrizes*. Para isso, vamos pegar todas as janelas que o kernel iria pegar e transformar em vetores, e colocar esses vetores como colunas de uma matriz. Então como resultado, vamos ter:
$
  X_"col" = mat(
    x_(0,0), x_(0,1),;
    x_(0,1), x_(0,2),;
    x_(0,2), x_(0,3),;
    x_(1,0), x_(1,1),;
    x_(1,1), x_(1,2),...;
    x_(1,2), x_(1,3),;
    x_(2,0), x_(2,1),;
    x_(2,1), x_(2,2),;
    x_(2,2), x_(2,3),;
  )
$

e o resultado obtido da convolução será $Y_"col"$ e estará no mesmo estilo de $X_"col"$. Para isso, precisamos achatar o kernel, para ser um vetor (como mostrei antes), então para nosso kernel $3 times 3$:
$
  K = mat(
    k_(0,0), k_(0,1), k_(0,2);
    k_(1,0), k_(1,1), k_(1,2);
    k_(2,0), k_(2,1), k_(2,2);
  )
$

termos que $K_"col"$ será:
$
  K_"col" = mat(
    k_(0,0);
    k_(0,1);
    k_(0,2);
    k_(1,0);
    k_(1,1);
    k_(1,2);
    k_(2,0);
    k_(2,1);
    k_(2,2);
  )
$

Logo, teremos que
$
  Y_"col" = K_"col"^T X_"col" + b 
$

Aqui, a nova matriz $X_"col"$ tem dimensões $M dot N times (H_"out" dot W_"out")$ onde
$
  H_"out" = floor((H+2P-M)/S + 1)   \

  W_"out" = floor((W+2P-N)/S + 1)
$

e $K_"col"$ tem dimensão $M dot N$. Essa operação do *im2col* modifica a forma que a matriz é computada, no entanto, ela *melhora o cálculo do gradiente*. Se você se lembra bem, dado um input $X$ e um conjunto de pesos $W$ e viéses $b$, uma camada linear de uma rede neural é dada por $Y = W X + b$. Perceba que, após fazer o im2col, a convolução se torna uma camada linear, e o gradiente da função de perda $L$ fica tão simples quanto calcular o gradiente de uma camada linear! Nesse caso, se a nossa ufnção de perda é $L$, então o gradiente em respeito a $K_"col"$ será:
$
  nabla_(K_"col") L = X_"col" delta^T
$
onde o $delta$ é o gradiente da função de perda em respeito às camadas posteriores ($Y_"col"$ mais especificamente).

No entanto, falamos isso tudo para uma imagem com apenas um canal. O que acontece quando a imagem tem múltiplos canais? Normalmente uma imagem padrão tem $3$ canais (vermelho, verde e azul) e conforme ela vai passando dentro de uma arquitetura de rede convolucional, a quantidade só aumenta. Vamos definir $X$ como a nossa imagem com $C$ canais:
$
  X = (X^((1)), X^((2)), ..., X^((C)))
$
a representação acima *não é uma matriz em blocos*, para facilitar a visualização, imagine como uma lista com várias matrizes $2$D, logo, $X in RR^(H times W times C)$. Nós vamos aplicar o im2col em *cada canal da imagem separadamente*, dessa forma, obtemos as $C$ matrizes:
$
  X^((1))_"col", X^((2))_"col", ..., X^((C))_"col"
$
depois, vamos concatenar todas elas em uma única matriz vertical
$
  X_"col" = mat(
    X^((1))_"col";
    X^((2))_"col";
    dots.v;
    X^((C))_"col"
  )
$
*Agora sim* isso é uma representação de uma matriz $2$D em *blocos*. Para uma imagem com $C$ canais, o filtro $K$ *também* terá $C$ canais, de forma que cada canal do filtro será aplicado ao respectivo canal da imagem. Logo, o filtro $K$ terá dimensões $M times N times C$. Então aplicaremos a mesma lógica nele que fizemos com $X$, só que em vez de uma matriz, vamos ter um vetor, então teremos:
$
  K_"col" = mat(
    K^((1))_"col";
    K^((2))_"col";
    dots.v;
    K^((C))_"col"
  )
$

De forma que $K_"col"$ é um vetor com $M dot N dot C$ elementos e $X_"col"$ é uma matriz de dimensões $(M dot N dot C) times (H_"out" dot W_"out")$. Agora conseguimos aplicar a mesma lógica que aplicamos para uma imagem com um único canal, e teremos:
$
  Y_"col" = K_"col"^T X_"col" + b
$
onde $Y_"col"$ será um vetor com $(H_"out" dot W_"out")$ elementos. Mas ainda não terminamos! Em uma única camada convolucional, costuma-se aplicar *múltiplos filtros*, de forma que cada filtro vai gerar uma feature map diferente e capturar um tipo de característica distinta das imagens.

Vamos então renomear algumas coisas, agora chamaremos a quantidade de *canais da imagem* como $C_"in"$ e a quantidade de *filtros que aplicaremos na imagem* como $C_"out"$. Então, cada filtro terá dimensões $M times N times C_"in"$ e teremos $C_"out"$ filtros. Uma abordagem que podemos pensar de cara, é fazer o que fizemos anteriormente para *cada filtro separadamente*. Vamos supor então que fazemos isso, e chamamos de $Y_"col"^((j))$ o resultado da convolução do filtro $j$ com a imagem. Sabemos que cada um desses $Y_"col"^((j))$ será um vetor com $(H_"out" dot W_"out")$ elementos. Então será que seria interessante *empilhar eles em uma matriz*?
$
  Y_"col" = mat(
    Y_"col"^((1)), Y_"col"^((2)), dots, Y_"col"^((C_"out"))
  ) in RR^((H_"out" dot W_"out") times C_"out")
$

Na verdade, isso é muito útil sim! Se você se lembrar das propriedades de matrizes em blocos, vai perceber que:
$
  Y_"col" = X_"col"^T K_"col" + b
$
onde
$
  X_"col" = mat(
    X^((1))_"col";
    X^((2))_"col";
    dots.v;
    X^((C_"in"))_"col"
  ) in RR^((M dot N dot C_"in") times (H_"out" dot W_"out"))   \
$
$
  K_"col" = mat(
    K^((1))_"col";
    K^((2))_"col";
    dots.v;
    K^((C_"out"))_"col"
  ) in RR^((M dot N dot C_"in") times C_"out")
$

Dessa forma, conseguimos transformar toda a operação de convolução em múltiplos canais e com múltiplos filtros em uma única multiplicação de matrizes, o que é muito mais eficiente computacionalmente. Além disso, essa abordagem facilita o cálculo do gradiente durante o backpropagation, permitindo que a rede aprenda de forma mais eficaz, pois a lógica que falei sobre a camada linear de uma rede neural *se aplica aqui também*.

=== col2im
Essa operação é mais utilizada para, a partir do gradiente de $X_"col"$, obtermos o gradiente com respeito de $X$ de volta para continuar as operações do backpropagation

== Pooling
Para as definições a baixo, vamos considerar janelas já transformadas em colunas após a operação de im2col, e o stride já aplicado. Ou seja, a entrada da operação de pooling será um vetor $x in RR^(m)$, de forma que a operação é aplicada em cada coluna da matriz $X_"col"$

#definition("Max Pooling")[
  Seja $x in RR^(m)$ a saída da camada de max pooling é dada por:
  $
    Y_(i j) = max x
  $
]

#theorem("Não-linearidade")[
  A operação de max pooling é não-linear, ou seja, não podemos expressá-la como uma combinação linear das entradas. Isso significa que a operação de pooling não pode ser representada como uma multiplicação de matrizes, o que dificulta a análise teórica da operação
]

#definition("Adjunto do Max Pooling")[
  O adjunto do max pooling consiste em você armazenar a posição da última entrada máxima de cada janela de pooling, e no backward, você propaga o gradiente apenas para essa posição, enquanto as demais posições recebem gradiente zero. Isso garante que o gradiente seja propagado corretamente através da operação de max pooling, permitindo que a rede aprenda padrões invariantes à posição do objeto na imagem
]

#example[
  $
    mat(a,b,c,d)
  $
  Supondo que $b$ é o maior valor, o max pooling vai retornar
  $
    b
  $
  Então no backward, a matriz gerada será:
  $
    mat(0,delta,0,0)
  $
]


#definition("Average Pooling")[
  Seja $x in RR^(k^2)$ a coluna representando uma janela $k times kip$ a saída da camada de average pooling é dada por:
  $
    y = (1 / k^2) sum_(i)^k^2 x_i
  $
]

#theorem("Linearidade do Average Pooling")[
  A operação de average pooling é linear, ou seja, podemos expressá-la como uma combinação linear das entradas. Isso significa que a operação de pooling pode ser representada como uma multiplicação de matrizes
]
#proof[
  Definindo a matriz
  $
    Q = 1/k^2 mat(1,1,1,...,1)
  $
  podemos escrever
  $
    y = Q x
  $
  assim, ainda obtemos seu adjunto como $Q^T$, espalhando o erro igualmente para todas as camadas
  $
    Q^T delta = 1/k^2 mat(delta;delta;delta;...;delta) = delta / k^2 mat(1;1;1;...;1)
  $
]


#pagebreak()

#bibliography("works.bib", title: "Referências")
