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

  João Pedro Jerônimo
]

#align(horizon + center)[
  #text(17pt)[
    Álgebra Linear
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
  = O que é e Motivação
]

#pagebreak()



#pagebreak()

#align(center+horizon)[
  = Matrizes
]

#pagebreak()



#pagebreak()

#align(center+horizon)[
  = Sistemas Lineares
]

#pagebreak()



#pagebreak()

#align(center+horizon)[
  = Espaços Vetoriais
]

#pagebreak()



#pagebreak()

#align(center+horizon)[
  = Transformações Lineares
]

#pagebreak()
