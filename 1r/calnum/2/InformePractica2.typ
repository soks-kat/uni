#set math.equation(numbering: "(1)")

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
Donada la funció $ x^3 = x + 40 $
i la formula per calcular la seva arrel
$ alpha = (20 + 1/9 sqrt(32397))^(1/3) + (20 - 1/9 sqrt(32397))^(1/3) $
Degut a que $1/9 sqrt(31397) approx 19.999 approx 20$ hi ha un error de cancelació quan és fa la resta entre les dues.

Podem veure que si utilitzem el metode de newton hi ha molt menys error i per tant el resultat és més precis.

En el apartat c podem veure que neuton produeix resultats més accurats i que ademés ho fa en menys iteracions, 9 comparat amb 35, aixó dona per concloure que newton és millor que el metode de bisecció.

Per comparar ordres de convergencia utilitzem la seguent formula $ lim_(n -> oo) abs(x_(n+1)-alpha)/abs(x_(n)-alpha)^p = C $
on p és el ordre de convergencia i $alpha$ és el resultat del metode de cardano.

Despres d'analitzar els ordres de convergencia ens dona que el metode de bisecció és d'ordre 1 i newton és d'ordre 2.

Una estrategia seria utilitzar la formula de cardano per trobar una approximació i utilitzar aquesta com a pivot per després utilitzar newton.

= Problema 2
En aquest cas no tenim un $alpha$ per calcular el ordre de convergencia per tant utilitzarem la formula alternativa
$ lim_(n -> oo) abs(x_(n+1)-x_n)/abs(x_(n)-x_(n-1))^p = C $
Podem veure que per $P=1$ la succesió tendeix cap a $0$ i per $P=2$ és manté relativament constant i creixent que porta a concloure que el ordre de convergencia és $2$, per comprovar he mirat per $P=3$ i podem veure que la succesió va al infinit.

= Conclusions
En aquesta practica s'ha vist empiricament el benefici d'utilitzar newton en comparació a altres metodes de calcular arrels.

El metode de bisecció pot tenir bons resultats pero necesita moltes iteracións per arrivar-hi. Les formules de cardano no són molt precises pero donen una approximació molt rapida. Newton és bastant ràpid sol pero ajuda molt tenir un pivot prop de l'arrel, per això crec que l'estrategia optima és utilitzar cardano com a pivot per newton.



