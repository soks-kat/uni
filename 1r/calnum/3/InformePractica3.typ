#show table.cell.where(y: 0): strong
#set table(
  stroke: (x, y) => if y == 0 {
    (bottom: 0.8pt + black)
  },
  align: (x, y) => (
    if x > 0 { center }
    else { left }
  )
)

#grid(
  columns: (1fr, 1fr),
  align(left)[
    Marina Catalan
  ],
  align(right)[
    NIU: 1752407
  ]
)

= Problema 1
=== a)
Els resultats de les comparacions de la funció $ 1/(1+25 x^2) $
amb les seves approximacions polinomiques usant per una nodes equidistants en base a la funció $ x_j = -1+j 2/n $
i per l'altra nodes de Chebychev definits com $ y_j = cos((2 j+1)/(n+1) pi/2) $
donen les seguents grafiques

#grid(
  columns: (1fr, 1fr),
  [
    #figure(
      image("4.png"),
      caption: [Grafic de grau 4],
    )
    #figure(
      image("16.png"),
      caption: [Grafic de grau 16],
    )
  ],
  [
    #figure(
      image("8.png"),
      caption: [Grafic de grau 8],
    )
    #figure(
      image("32.png"),
      caption: [Grafic de grau 32],
    )
  ]
)

=== b)
#figure(
  table(
    align: left,
    columns: 3,
    [Grau], [Equidistants], [Chebychev],
    [4], [0.432692], [0.4978],
    [8], [0.29987], [0.222186],
    [16], [4.22345], [0.193244],
    [32], [1422.33], [0.20299]
  ),
  caption: [Taula del error maxim a cada grau]
)

== Conclusions
Aquesta pracrica ha mostrat que és produeixen grans errors quan és fa interpolació amb punts equidistants. Aquest error és degut al fenomen de Runge, com s'ha vist aquest fenomen pot ser evitat si s'utilitzan punts que no son equidistants tal com ha proposat Chebychev. Usant aquests punts com a nodes és pot mantendre una bona acuracia en quan es calcula en graus elevats.
