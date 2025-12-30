#import "@typst_template/gay:0.0.1": conf, rainbow
#show: conf

== Definicions
- Order: number of verteces.
- Size: number of edges.
- Path: Sequencia de vertex connectats linealment, la llargaria és el numero de vertex.
- Circuit: camí tancat. FDF també conta coma a circuit.
- Camí reduit: no conté una sequéncia de tipus $σ^(-1)σ$ o $σ σ^(-1)$ ie no va i torna pel mateix camí.
- Valencia: numero de vertex que estan tocant el teu vertex
- Conex: 
  - No dirigit: totes les parelles de vertex tennen un path entre elles per tant cap vertex és innaccessible. 
  - Per comprovar has d'assegurar que un vertex te path amb tots els altres vertex.
  - Dirigit: 
  - Feblement connex: si reemplaçes totes les arestes dirigides per no dirigides tens un graf connex.
  - Fortament connex: entre cada parell $u v$ hi ha un path de $u$ a $v$ i de $v$ a $u$
  - Component connex: subgraf connex.
Teorema d'Euler: Sigui G un graf no dirigit  connex. Llavors existeix un circuit d'arestes que passa un sol cop per cada aresta si i només si la valencia de tots els nodes es parella o tots els vertex són parells excepte el principi i el final .

== Arbres
G és un graf connex i no diriigit per  tant les seguents affirmacións són la mateixa:
- G és un arbre: és connex i no té circuits reduits
- G és únicament connectat arcament: per cada 2 vertex de G hi ha només un camí reduit  de v a w.
- $X(G) = 1$: $X (G)  = |V| - |E| $

G és un arbre finit. Llavors G te com a mínim una fulla (vértex amb valéncia 1) 

#rainbow[Arrelat]: és un arbre on un dels vertexs han sigut assignats com el node base.
// #image("maxresdefault.jpg", width: 50%)
- Profunditat: la distància màxima d'una fulla a l'arrel
- Parent: el vertex únic adjecent a $v$ de profunditat $p-1$

== Travesar arbres
#rainbow[In depth search:]
#image("pictures/depth_first.png", width: 50% )
This type fails completely on those that aren't trees unless you add checks on whether you have visited a root before.

#rainbow[Breadth-first search:]
#image("pictures/breadth_first.png", width: 50% )
Checks out siblings before children.
Calculates more accurate depths by finding shortest path from the root to any vertex, therefore it returns the minimal spanning tree.

== Graphs amb pés
Cada aresta té un pés $omega((x, y))$
Un path té el pés
$ omega(alpha):=sum_(i=1)^n omega((v_(i-1), v_i)) $

Tots els vertexs que es poden arribar tenen $"cost" ("start", v) < oo$
$"cost"("start", v) < oo = sigma ("start", v) = "shortest distance"$
$ sigma(u, v) <= sigma(u, x) + sigma(x, y) $

Teorema: qualsevol sub-path d'un path minimal és un path minimal (path més curt).

#rainbow[Dijkstra]: retorna un arbre on cada camí és el camí més curt a aquell node.
#image("pictures/breadth_first.png", width: 50% )
- S'organitza els vertexs en una priority queue basada en la distancia al origen.
- DA tindrà un numero finit de pasos

#rainbow[A\*]:
la cua es basa en el cost (distancia al origen) i una funció heuristica que és una subestimació del cost del vertex al desti
