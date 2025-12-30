#align(center)[= Programació d'un algorisme A\*]

#grid(
  columns: (1fr, 1fr),
  align(left)[
    Marina Catalan
  ],
  align(right)[
    NIU: 1752407
  ]
)

== Introducció
Utilitzant les dades del projecte OpenStreetMap (https://www.openstreetmap.org/) definides en els fitxers nodes.csv i carrers.csv.

Implementar un algorisme A\* per trobar el camí més curt entre dos nodes demanats per l'usuari. Fent servir el que hem aprés a classe i el codi de practiques anteriors per crear aquest codi.

== Execució
Compilació:
```bash
gcc -Wall -lm -o AEstrella AEstrella.c
```

Execució:
```bash
./AEstrella <node_entrada> <node_sortida>
```

== Estructura del codi
=== Main
Llegeix el fitxer Nodes.csv i guarda la informació en una llista de nodes. Aquest csv ja esta ordenat peró per seguretat és fa un ```c qsort()```, aixó és fa per facilitar la busqueda de nodes més tard.

El fitxer Carrers.csv és llegeix linea a linea i és cerca el index dels nodes a la llista de nodes utilitzant una funció de cerca binària anomenada ```c binsearch()```, per cada parell de nodes s'afageixen mutuament al principi de la seva llista de fills, que pren la forma d'una llista enllaçada.

Un cop omplerta la estructura de dades, és busca a la llista de nodes els id's dels nodes que s'han passat com a arguments i s'executa ```c AStar()``` per trobar el camí més curt entre els dos, finalment s'utilitza la funció ```c path()``` per mostrar el camí trobat.

=== AStar
Funció per trobar el camí més curt d'un node a un altre i la distància recorreguda basat en una donada heurística.

Primer és extreu el primer element de la cua de prioritat, aquesta esta ordenada en basada en la suma del cost i la heuristica. Per cada dels seus fills és mira si el cost desde aquest pare és més baix al cost que ja tenen, si és el cas el node s'asigna com el seu pare i el fill s'afegeix a la cua de prioritat mitjançant la funció ```c afegir()```.

=== Pq_add
Funció per afegir un node "a" a la cua de prioritat.

Si la llista està buida asignar a com a arrel i retornar.

La funció té dos parts, la primera és travesar la llista per trobarse a un mateix i si el node que ja està té un cost més gran eliminar-se de la llista sinó retornar. La segona part és travesar la llista per trobar el lloc on s'ha d'instertar el node i insertar-lo. La comparació dels costos és fa a base de la funció ```c cmp_cost()```.

=== Dist
Calcular la distancia entre dos punts.
=== Cmp_id
Compara els id's de dos nodes, utilitzada en ```c qsort()```.
=== Cmp_cost
Compara el cost més la heuristica de dos nodes, retorna un bool corresponent a si el primer és més gran que el segon, utilitzada en ```c afegir()```.
=== Path
Serveix per imprimir el camí entre el ```c node_entrada``` i el ```c node_sortida```, el camí és troba recorrent del final al principi mirant el pare de cada node.
=== Print_queue
Imprimeix una llista enllaçada, utilitzada per debugejar.

== Resultats
#figure(
  caption: [Mapa de OpenStreetMaps amb el camí trobat superposat],
  grid(
    columns: (auto, auto),
    gutter: 1em,
    align(left)[
      #image("./pictures/ex1.png")
    ],
    align(center)[
      #image("./pictures/ex2.png")
    ]
  ),
)
