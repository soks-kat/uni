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

- Poden fer de fortes a una entitat més dèbil
- Poden tenir relacions normals amb altres entitats

- No tenen risc d'incosistencies

= SQL

