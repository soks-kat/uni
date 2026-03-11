#import "@typst_template/gay:0.0.1": *
#show: conf

#outline()
// #set heading(numbering: "1.")
= Info general
#image("notacio.png")
=== Atributs
Defineixen les entitats.

*Multivalorat:* Pot tenir més d'un (correus).

*Derivat:* Es pot deduir en base a altres atributs (edat de data de naixement).

*Compost:* Es pot subdividir (una data).

=== Relacións
*Grau:* Numero de entitats que participen en una relació (binaria, ternaria).

*Arquitectura:* 1-N

#math.quad *Cardinalitats:* Diu quina lletra va a cada branca de la relació

#link(<feble>)[*Feble:*] No és pot identificar sol.

*Especialització:* Subgrups especifics d'una entitat, hereden els atributs del seu pare.
#image("heredacio.png", width: 50%)
= Integritat
Les regles de l'integritat guaranteixen que l'usuari no peti el programa.

== Especifiques
- Només relevant a la teva BD
- Coherencia amb l'escenari (manté regles internes)

== Generals
Per tota base de dades
=== Dominis
Dominis son els typs de les variables.
=== Entitats
- Unicitat (clau primaria unicament identificable).
- No hi ha repeticións de files senceres a la taula.
- Una clau primaria pot estar composta de claus cadidates(claus simples)
=== Referencial
- En una relació una entitat nula no pot tenir altres entitats, una entitat no nula si que pot tenir nuls.
- Entendre quan entitats poden estar relacionats amb nulls.

= Febles <feble>
#image("febles.png")
- No tenen CP propia, depenen del CP del seu pare per identificarse
  - S'indentifiquen mitjançant una CP externa i un discriminant
  - Només poden tenir un pare (La relació amb el pare té doble borde)
- Redueixen Redundància

- Només poden tenir un discriminant
- Les relacions febles no tenen discriminants ni CP, com cap altre relació
  - De fet, segurament no tenen ni atributs most of the time
  - wawa

- Poden fer de fortes a una entitat més dèbil
- Poden tenir relacions normals amb altres entitats

- No tenen risc d'incosistencies

= Normalització
Consisteix en l'aplicació de reducións seguides per tal d'eliminar informació redundant. Basicament has de separar les teves taules fins que no hi hagi informació repetida.

== Dependéncia funcional (Df)
Si consideren una funció on per qualsevol x hi ha una y que pot ser igual o different que un altre y i per qualsevol y hi ha una x que ha de ser distincte (si x canvia y pot canviar o no, peró si y canvia x ha de canviar). Tenim que y és dependent de x (x és un determinant).

Idealment volem que tots els atributs de la taula siguin dependents solament de la clau primaria i independendts entre si.

*Df completa:* és dona quan un atribut depen de $X$ i no depen de cap subconjunt de $X$ per exemple si tenim una clau primaria composta i un dels atributs depen de la clau i una de les sub-claus no seria completa.

*Df transitiva:*
- $B <- A$ i $A arrow.l.not B$ $B$ depen de $A$ 
- $C <- B$
- $=> C <- A$

== Normalització de Codd
Has de fer projeccións successives fins que és compleixi el seguent.
- *1FN:* Tots els atributs són simples.
- *2FN:* Compleix 1FN i els atributs que no siguin CP/CC tenen Df completa amb la CP
- *3FN:* Compleix 1FN i 2FN i tots els elements que no formen part de la CP/CC són mutuament independents.

#example()[
  $R(A,B,C,D)$
  Clau primaria: $(A,B)$\
  $R.A -> R.D$\
  $R.(A, B) -> R.C$

  Hauriem de fer les projeccións:\
  $R_1(A, D)$ Clau primaria $A$\
  $R_2(A,B,C)$ Clau primaria $(A,B)$
]

== Forma normal de Boyce-Codd (BCFN)


= Algebra relacional
== Rename
$T = R "rename" A: A'$
== Projecció/Select
Sigui $R$ una relacióde grau $n$ amb esquema $R(A_1, A_2, ... A_n)$. La projecció d'$R$ sobre els atributs $i, j, k < n$ és una nova relació $T$ amb esquema $T(A_i,A_j, A_k)$.

#columns(2, gutter: 8pt)[
  #align(right, block[
  #set align(left)
    *SQL:*\
    Select $A_i, A_j, A_k$\
    From R\
  ])

  #colbreak()

  #align(left)[
    *AR:*\
    $T = R(A_i, A_j, A_k)$
  ]
]

== Restricció/Where
Sigui R una relació de grau n i esquema R(A1, A2, ..., An) i Q una condició
definida a R. La restricció de R segons Q és una relació S amb el mateix
esquema de R i amb cos format per les tuples de R que satisfan Q
#columns(2, gutter: 8pt)[
  #align(right, block[
  #set align(left)
    *SQL:*\
    Select \*\
    From R\
    Where R.C < 3
  ])

  #colbreak()

  #align(left)[
    *AR:*\
    $S = R "Where" Q$
  ]
]
== Producte cartesiá/Join
Es fa una combinació de totes les files dels dos
#columns(2, gutter: 8pt)[
  #align(right, block[
  #set align(left)
    *SQL:*\
    Select \*\
    From R, S\
    // Where R.B = S.B
  ])

  #colbreak()

  #align(left)[
    *AR:*\
    $T = R crossmark S$
  ]
]
*Join natural:*\
En el producte cartesià és fa una restricció implicita que els atributs que tenen en comú han de ser iguals.

Donades uns atributs $A = (a_1, … ,a_n)$, $B = (b_1, … ,b_p)$ i $C = (c_1, … , c_,)$
Siguin $R(A,B)$ i $S(B,C)$ dues relacions.
El join (natural) de $R$ i $S$ és la relació $T$ amb esquema $T(A, B, C)$ i cos format per a totes les tuples $(a, b, c)$ tals que
$(a, b) in R$ i $(b, c) in S$

== Unió
Si $R$ i $S$ tenen els mateixos atributs retorna les files d'un sobre les files de l'altre i treu duplicats.

== Intersecció
Agafa les files que estiguin als dos.

== Ampliació
Apliques una funció a un o més atributs de $R$ i guardes el resultat com un nou atribut d'$R$ 

$R "add" O p(X) "as NouAtribut"$

== Agregació
Flattens by one dimension, if you want to query this you have to add a column which is the flattened output of the rest.

$T= "Agrega" R "add" "funció"(b)$\
alternatively if you need to group by\
$T= "Agrega" R "group by" a "add" "funció"(b)$\

== Diferència/not in
$T = R\\ S$

== Divisió
Find the CP $t$ in $R$ such that all rows of $S$ are contained in the subgroup of $C P = t$\
Get the keys where in a groupby the lil table includes $S$
$T = R\/S <=> T(X) = R[X]\\((R[X] crossmark S) \\ R)[X]$

= Diseny físic
