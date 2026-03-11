#import "@preview/tiptoe:0.4.0" as tiptoe
#import "@preview/lilaq:0.5.0" as lq
#import "@typst_template/gay:0.0.1": *
#show: conf

#let arrow = $quad -> quad$
// #set enum(numbering: exercise_numbering)
#outline()

#heading([Todo list], depth: 2, outlined: false)
#align(left)[
  #table(columns: 2, align: left, 
    [Done], [Todo], 
    [
      - Lineals
      - Invertir lineals
      - Homogenies
      - Cond ini
      - Sistemes
      - Wronskia
      - Metodes feos
      - Edo exacta
    ], [
      - Var sep
      - Intuició
      - Series
      - Grafiques
      - Matrius
    ]
  ) <pending>
]

= Lineals
== 1r ordre
*$ y' = a(t)y + b(t) $ <ini>*
Si construïm una composició de dos particulars $y_1 - y_2$ les $b(t)$'s és cancel·len i tenim una homogènia. $y_1-y_2 = y_h$
$ y_h' = a(t)y_h $ <homo_pri>
Aquesta és resol com una equació de #link(<pending>)[variables separades] i ens dona.
$ y_h = C e^(integral a(t)) $ <homo>
On $C$ és tractarà com una funció en contes de constant. Si derivem $y_h$ tenim 

$ y_h ' = C' e^(integral a(t)) + C a(t) e^(integral a(t)) $
Si fem plug de @homo en @ini tenim
$ y_h ' = a(t)C e^(integral a(t)) + b(t) $
Igualant les dues equacions tenim
$ C' e^(integral a(t)) = b(t) $
$ C' = b(t)/e^(integral a(t)) $
$ C = integral b(t)/e^(integral a(t)) $ <C>
Donat $y_1-y_2 = y_h quad y = y_h + y_p<-$ una $y$ particular on $y_p = $ insertar la $C$ @C en la homogènia @homo i ens dona $y_p = integral b(t)/e^(integral a(t)) e^(integral a(t))$


Finalment tenim
$ y = C e^(integral a(t)) + integral b(t)/e^(integral a(t)) e^(integral a(t)) $
On C torna a ser una constant la qual és resolt amb les condicions inicials.

== 2n ordre <2n_lin>
*De la forma $x'' + A x' + B x = C(t) "amb" A, B in RR $ *
=== Homogènies
$C(t) = 0$
*$ x'' + A x' + B x = 0 $ <h_ini>*
Assumim $x = e^(lambda t)$ #link(<2n_intu>)[explicació].
$ lambda^2 e^(lambda t) + A lambda e^(lambda t) + B e^(lambda t) $
Traiem factor comú $e^(lambda t)$ ara tenim una equació de segon grau anomenada el polinomi caracteristic
$ lambda^2 + A lambda + B = 0 $
Diem que les solucions són $lambda = a_1$ i $lambda = a_2$. 

*Per $a_1$ i $a_2$ reals:*

Substituint a $x = e^(lambda t)$ tenim $ <𝑒^(𝑎_1 𝑡) ,𝑒^(𝑎_2 𝑡)> $

*Per $a_1$ i $a_2$ complexos:* <complexos>

$a_2 = dash(a)_1 quad a_1 = a + b i quad a_2 = a - b i $

$ < e^((a + b i)t), e^((a - b i)t)> quad = quad <e^(a t)cos(b t), e^(a t)sin(b t)> $

* Si $a_1 = a_2$:*

$ <e^(a t), t e^(a t)> $

La solució final s'escriu com una combinació lineal dels elements de la base.
$ x(t) = k_1 e^(a_1 t) + k_2 e^(a_2 t) $

=== No homogènies
Igual que en el cas de grau 1, $y = y_h + y_p $
*$ x'' + A x' + B x = C(t) $ <nh_ini>*
LHS fer com si fos homogènia.
Diguem que les solucions de la $P_c$ són $a$ i $b$
$ x_h = k_1 e^a t + k_2 e^b t $ <nh_homo>

Per trobar la particular $y_p$ tractarem amb $C(t)$. Ho processarem com uha de tres funcións i multiplicacións d'aquestes.

*$C(t) = e^(a t)$:*

En aquest cas la base és queda igual i dona 
$ C(t) = e^(a t) arrow x_p = l_1 e^(a t) $
*$C(t) = cos(b t), sin(b t)$:*

Volem veure les $lambda$'s que generen aquesta funció quan fem $e^(lambda t)$ mirem com a referencia el #link(<complexos>)[cas de solucions complexes] i veiem que $cos(b t)$ és genera per $lambda = b i$, també veiem que hi han dos solucions i l'altra solució sempre és la conjugada de la primera per tant tenim $lambda = b i, lambda = -b i $. Aixó dona que qualsevol base 

$ C(t) = cos(b t) arrow x_p = l_1 cos(b t) + l_2 sin(b t) $ 
igualment tenim 
$ C(t) = sin(b t) arrow x_p = l_1 cos(b t) + l_2 sin(b t) $ 

Qualsevol cosa que multiplica un dels elements també multiplicarà l'altre 
$ C(t) = e^(a t) cos(b t) arrow x_p = l_1 e^(a t) cos(b t) + l_2 e^(a t) sin(b t) $

*$C(t) = a_0 + a_1 x + a_2 x^2 +...:$*

Per fer la base és construeix un polinomi generic del mateix grau, per tant ha de tenir tots els termes de grau més petit al present.
$ C(t) = t^2 arrow l_1 + l_2t + l_3 t^2 $
Si està multiplicant un dels tipus anteriorment explicats, cada terme del polinomi multiplica.
$ C(t) = t e^t arrow x_p = l_1 e^t + l_2 t e^t $ <nh_part>

// Per la $C(t)$ és veu la base associada a aquesta funció, trobar la solució $lambda$ de la funció i després trobar les altres funcions que generen aquesta solució.
// #example[
//   $ e^t quad &-> quad <e^t> $
//   $ sin(x) quad &-> quad <sin(x), cos(x)> $
//   $ t e^t quad &-> quad <e^t, t e^t> $
// ]
//
// Es calcula la combinació lineal dels elements de la base, aquest és la solució particular de @nh_ini.
//
// Per $C(x) = "polinomi" $ construeixes un polinomi del mateix grau. I és resol igual que la base.
//
Si a la $x_p$ hi ha algún terme en comú amb $x_h$ és multiplica tots els termes de $x_p$ per $t$.
//
// #example(title: $x'' + x = t$)[
//   Es construeix un olinomi del mateix grau.
//   $ x_p = l_1t + l_2 $
// ]
//
#example(title: $x'' + x' = t$)[
  L'homogénia dona
  $ cases(lambda = 0, lambda = -1) $
  Que és transforma en la solució
  $ x_h = k_1e^(-t) + k_2e^0 = k_1e^(-t) + k_2 $
  Es construeix un polinomi del mateix grau.
  $ x_p = l_1t + l_2 $
  Com que $x_p$ i $x_h$ tenen un terme constant aquests és poden cancelar per tant s'ha de multiplicar $x_p · t $ que dona
  $ x_p = l_1t^2 + l_2t $
]
// // Si hi $C(t)$ és una multiplicació d'un polinomi amb un dels anteriors $(e^(lambda t), t e^(lambda t), e^(a)cos(b)) $ la $x_p$ també serà aquesta multiplicació.
// // #example[
// //   $ x $
// // ]

Es calcula la seva primera i segona derivada i és fa plug a @nh_ini.
$ x_p'' + A x_p' + B x_p = C(t) $
Es resol com un sistema d'equacions per totes les $l$.

El resultat final és $x = x_h + x_p$ @nh_homo, @nh_part
Si és problema de condicions inicials resols les $k$'s amb aquelles

== Trobar EDO a partir de solucións
=== Amb coeficients constants
Tindrás una base completa amb solucións del tipus $"polinomi", e^(a t), cos(b t) " i" quad sin(b t)$ o multiplicacións d'aquestes. Dedueixes les lambdes que generen aquests.
#v(.5em)
- *Polinomi:* implica que la lambda està repetida, el numero de vegades iguala el grau del polinomi. Si no multiplica res significa que $lambda = 0$.
- *$e^(a t):$* Significa que $lambda = a$.
- *$sin(b t)$ i $cos(b t):$* Significa que $lambda = plus.minus b i$.
- Si $e^(a t)$ multiplica $sin(b t)$ i $cos(b t)$ les lambdes és sumen per tant tenim $lambda = a plus.minus b i$

#v(.5em)
Un cop tens les lambdes construeixes un polinomi que té aquestes com a solució.
$ (x-lambda_1)(x-lambda_2) = 0 $
$ x^2 - (lambda_1 + lambda_2)x + lambda_1 lambda_2 = 0 $
Reemplaces les $x^n arrow x^((n))$
$ x'' - (lambda_1 + lambda_2)x' + lambda_1 lambda_2x = 0 $

=== Amb coeficients variables
Sent $<x_1, x_2, ..., x_n>$ una base de $n$ solucións linealment independents el #link(<wronskia>)[wronskià] $!= 0$. Sabent que la solució d'una lineal pren la forma $x = x_1 + x_2 + ... + x_n$ tenim que $x$ és una combinació de les altres i per tant és dependent de les altres com que la base $<x_1, x_2, ..., x_n, x>$ són linealment dependents el #link(<wronskia>)[wronskià] $= 0$.
$ mat(delim: "|", 
  x_1, ..., x_n, x;
  x'_1, ..., x'_n, x';
  dots.v, dots.down, dots.v, dots.v;
  x^((n)), ..., x^((n))_n, x^((n))
)  = 0 $
I ens donarà una equació de la forma.

$ a_n x^((n)) + ... + a_1 x' + a_0 x = 0 "on" a_1, a_2, ..., a_n "són funcións" $

= Homogènies
Aquestes homogènies $!=$ homoènies lineals.

Una homogènia té la forma
$ y' = f(y/x) $
Es fa canvi de variable $u(x) = y(x)/x$ $quad y(x) = u(x)x$
$ faint("derivant" y(x) ->) u'(x) x + u(x) = f(u(x)) faint(<-"substituint a" f(y/x)) $
$ u(x)' = (f(u(x)) - u(x))/x $
I es resol com de variables separades.
$ integral 1/(f(u)-u) d u = integral 1/x d x $

// = Equacións exactes
= Senyors amb noms
#link("https://typst.app/project/pb9lVFmAHgyGKF8iLOFG20")[Exemples de resolució]
== Equacions d'Euler
*L'equació 
$ sum_(i=0)^n a_i t^i x^((n)) = 0 $*
Es pode resoldre usant el cavi $x(t) = x(u)$ amb $t = e^u$ que la transforma en una equació de coeficients constants.

Una alternativa és buscar una base de solucions a partir de solucions linealment independents de la forma $x(t) = t^k$ amb $k$ una constant.

== Equacions de Bernouilli
*L'equació 
$ x' + a(t) x = b(t) x^n $*
Es pot resoldre usant el canvi de variable $y=x^(1-n)$.

== Equacions de Riccati
*L'equació 
$ x' = a_0(t) + a_1(t)x + a_2(t)x^2 $*
Es pot resoldre usant una solució particular $alpha(t)$ usant el canvi $x(t) = alpha(t) + 1/y(t)$.

= Equacións exactes
*De la forma
#block($ quad f(x,t)d t + g(x,t)d x = 0 "on" (partial f)/(partial x) = (partial g)/(partial t) $)*

Per tota equació exacta, existeix una funció (la funció potencial) $V(x,t)$ la qual és defineix com.

$ (partial V)/(partial t) = f(x,t),(partial V)/(partial x) = g(x,t) $
La solució ve donada per les corbes de nivell definides per $V(x,t) = C, C in RR$, per tant s'ha de trobar $V$

$ (partial V)/(partial x) = g(x,t) $
Integrem
$ V = integral g(x,t) d x  = G(x, t) + K(t) $ <exacte_1> 
Com que és integral hi ha una constant, com que l'integral és respecte $x$ la constant $K$ serà constant només respecte $x$ per tant pot estar en funció de $t$ 

Derives @exacte_1 respecte $t$ per tenir $(d V)/(d t)$ aixi pots igualar_ho a $f$
$ (d V)/(d t) = (d G)/(d t) + K'(t) = f(x, t) $
ailles $K$ i fas plug a @exacte_1, el resultat final serà les corbes de nivell d'aquesta nova equació

= Sistemes d'equacións <sistemes>
*Per
#block($ quad  cases(
  1: x'_1 = a x_1 + b x_2,
  2: x'_2 = c x_1 + d x_2
) quad a,b,c,d in RR $)*
Escrivim un en funció del altre i derivem.
$ 1:quad x_2 &= 1/b x'_1 - a/b x_1\
  x'_2 &= 1/b x''_1 - a/b x'_1
$

Fem plug a 2 i tenim
$ 2:quad 1/b x''_1 - a/b x'_1 = c x_1 + 1/b x'_1 - a/b x_1 $
$ 1/b x''_1 - (1 + a)/b x'_1 + (a/b - c) x_1 = 0 $
Ara tens una equació lineal homogenia del mateix ordre que la dimensió del teu sistema d'equacións. #link(<2n_lin>)[Com resoldre lineals].

= Matrius <matrius>
*Per\ $x' = A x$*

La resolució d'aquest sistema que és l'identitat al $0$ és diu la *matriu fonamental $Phi$*, en el cas que $A$ sigui una matriu de coefficients constants la matriu fonamental és defineix com 
$ Phi(t) = e^(A t) $
Aquest calcul és més factible si #link(<diagonalitzar>)[diagonalitzes] $A$
$ e^(A t)= P e^(D t) P^(-1) $
On 
$ e^(D t) = 
mat(
  e^(lambda_1 t), 0, ..., 0;
  0, dots.down, , dots.v;
  dots.v, , dots.down, 0;
  0,dots, 0, e^(lambda_n t)
) $

Si vols invertir el procés i trobar $A$ per una $Phi$ donada fas $A = Phi' crossmark Phi^(-1)$ per tant només pot haver hi una $A$ si $Phi$ és invertible ($"Det"(Phi) != 0$) i tots els seus components són derivables.

= Variació amb condicions inicials i parametres
Per veure com actua una funció respecte les seves condicions inicials o els seus parametres és fa la derivada respecte aquestes.

== Respecte condició inicial
*Per 
#block($ cases(
  x' &= f(t, x; lambda),
  x(t_0) &= x_0
) $)*

Resolem la edo inicial per trobar $x(t)$, Utilitem la condició inicial per trobar la constat con a funció de la condició inicial $C(x_0)$, fem plug d'aquest dins $x(t)$ per tenir 
$ phi = x(t, x_0) $ <phi> 

=== Utilitzant formula
$ Phi = (partial x)/(partial x_0) $
Tenim
// $ cases(
//   Phi' = (partial f)/(partial x) (x_0) Phi,
//   Phi(t_0) = 1
// ) $
$ cases(
  Phi' = J_x (phi) Phi,
  Phi(t_0) = 1
) $

*Primer ordre:*

$J_x = (partial f)/(partial x)$ fem plug de $phi$ en aquesta nova equació ara tens
$ cases(
  Phi' = (partial f)/(partial x) (x_0) Phi,
  Phi(t_0) = 1
) $ <primer>


Fas la parcial i l'evalues a $x_0$, resols la EDO per trobar $Phi$. Utilitzes $Phi(t_0) = 1$ per trobar l'expressió final
$ cases(
  "si" Phi(t) > 0 => "resultats divergeixen",
  "si" Phi(t) < 0 => "resultats convergeixen",
  "si" Phi(t) = 0 => "resultats és mantenen"
) $

#example(title: $display(cases( x' &= x^2, x(0) &= x_0))$)[
  $ x(t) = -1/(t+c) $
  $c = -1/x_0$
  $ phi := x(t;x_0) = x_0/(1-t x_0) $

  $ Phi' = (partial f)/(partial x)(phi)Phi = (2x_0)/(1-t x_0) Phi $
  Tenim la edo de variables separades.
  $ cases(
    Phi' &= (2x_0)/(1-t x_0) Phi,
    Phi(0) &= 1
  ) $
  Que dona
  $ Phi = C/(1-t x_0)^2 = 1/(1-t x_0)^2 $
  $Phi = 1/(1-t x_0)^2$ és més gran que 0 per tant els resultats divergeixen.
]

*Segon ordre:*

#block($ cases(
  x'' = a x' + b x + c(t),
  x(t_0) = x_0,
  x'(t_0) = v_0
) $)

Construeix un sistema de primer ordre de dimensió 2. Aixó és fa introduint una segona variable $y$ on posem que $x' = y$ aixó dona el sistema:
$ cases(
  x' = f_x(y) &= y,
  y' = f_y(x, y, t) &= a y + b x + c(t)
) $ <formula> 

Recordem que 
$ Phi' = J (phi)Phi $

On 
$ J = mat(
  (partial f_x)/(partial x), (partial f_x)/(partial y);
  (partial f_y)/(partial x), (partial f_y)/(partial y)
) = mat(
  0, 1;
  b, a
) $

Fent plug a @formula tenim
$ vec(Phi'_1, Phi'_2) = mat(0, 1; b, a)vec(Phi_1, Phi_2) $
Que dona el sistema
$ cases(
  Phi'_1 = Phi_2,
  Phi'_2 = b Phi_1 + a Phi_2
) $

#link(<sistemes>)[Resoldre sistemes]

=== Sense la formula
Es bastant directe agafes @phi i la derives respecte $x_0$.

== Respecte un parametre
*Per 
#block($ quad cases(
  x' = f(t,x; lambda),
  x(t_0) = x_0(lambda)
  ) $)*
Definim $ y = (partial x(lambda))/(partial lambda) $
Differenciem per regla de la cadena
$ cases(
  y' = (partial f)/(partial x)y + (partial f)/(partial lambda),
  "si" x_0 "no depen de" lambda => y(t_0) = 0
) $ <nh_par>
Resol la EDO linear.

= Wronskià <wronskia>
Donada una base de solucions $<x_1, x_2, ..., x_n>$ el wronskià és
$ W(x_1, x_2, ..., x_n) := mat(delim: "|", 
  x_1, ..., x_n;
  x'_1, ..., x'_n;
  dots.v, dots.down, dots.v;
  x^((n-1)), ..., x^((n-1))_n
) $
Si $<x_1, x_2, ..., x_n>$ són linealment dependents $=>$ wronskià $= 0$.

Per tant $<x_1, x_2, ..., x_n>$ són linealment independents $<==>$ wronskià $!= 0$.

= Grafiques
*Per un sistema de edos
#block($ quad  cases(
  x' = f_x (x, y),
  y' = f_y (x, y)
) $)*

== Analitzar equilibris
Els equilibris són els punts on $(x', y') = (0,0)$, Per analitzar-los hem de calcular els vaps i veps del jacobiá (també escrit com $D f$).
$ D f = mat(
  (partial f_x)/(partial x), (partial f_x)/(partial y);
  (partial f_y)/(partial x), (partial f_y)/(partial y)
) $

Per trobar els vaps utilitzes el polinomi catacterístic
$ P c(D f) = lambda^2 - "tr"(D f) lambda + "det"(D f) $

Abans de seguir endavant amb aquest métode has de comprovar que als equilibris s'els pot aplicar el teorema de Grobman Hartman
// #theorem()


#let x = lq.linspace(-1, 2)
#show: lq.set-grid(
  stroke: text-color.transparentize(40%)
)
#show: lq.set-diagram(
  xaxis: (
    stroke: text-color
  ),
  yaxis: (
    stroke: text-color
  )
)
#lq.diagram(
  //lq.place(0,0)[#lq.mark()],
  lq.line(
    stroke: purple,
    tip: tiptoe.stealth,
    toe: tiptoe.stealth,
    (-0.5, 0), (0.5, 0)
  ),
  lq.line(
    stroke: purple,
    tip: tiptoe.stealth.with(rev: true),
    toe: tiptoe.stealth.with(rev: true),
    (0, -0.5), (0, 0.5)
  ),

  //lq.place(1,0)[#lq.mark()],
  lq.line(
    stroke: purple,
    tip: tiptoe.stealth.with(rev: true),
    (0.5, 0), (1.5, 0)
  ),
  lq.line(
    stroke: purple,
    tip: tiptoe.stealth,
    toe: tiptoe.stealth,
    (0.64, 0.35), (1.35, -0.35)
  ),

  lq.scatter(
    (0, 0, 1),
    (0, -1, 0)
  ),
  
  //lq.place(0,-1)[#lq.mark()],
  lq.line(
    stroke: purple,
    tip: tiptoe.stealth,
    (0, -0.5), (0, -1.5)
  ),
  
  //lq.place(4/5, 1/5)[#lq.mark()],

  // lq.contour(
  //   lq.linspace(-2, 2, num: 20),
  //   lq.linspace(-2, 2, num: 20),
  //   (x, y) => (x * (1 - x - y)+ y * (-2 + 3 * x - 2 * y)),
  //   // (x, y) => x * y,
  //   map: color.map.icefire
  //   // color: desaturated
  // )
  lq.quiver(
    lq.arange(-2, 3, step:0.5),
    lq.arange(-2, 3, step:0.5),
    (x, y) => (x * (1 - x - y), y * (-2 + 3 * x - 2 * y)),
    color: desaturated,
    scale: 0.05
  )
)

= Fun facts
#theorem(title: "Teorema de Picard")[
  Sigui $dash(R)$ una area rectangular finita

  Per $y' = f(x, y) $ on $f, (partial f)/(partial t)$ continues dins el rectangle. Cada punt dins el rectangle té només una solució.
  
  Aixo implica:
  - Demonstra existencia i unicitat local.
  - Cada problema de valor inicial té una unica solució.
  - No és poden tallar les solucions.
  - Guaranteix que cada punt dins el rectangle té una solució local, no guaranteix que perduri tot el rectangle.
  - Derivada no continua $=>$ no hi ha unicitat.
]


*Per edos autonomes:*

Autonoma significa que $y' = f(y)$ una no autonoma seria $y' = f(y, t)$
- No depen de la parametritxació
- $y(t) "és solució" => y(t+c) "també"$
- $y(t)$ és monotona
- $y(t) < c quad"i"quad y' >0 => lim_(x->oo) = c <=> c$ és un punt d'equilibri ie $f(c) = 0$ 

== Matrius
- és invertible $<=> "determinant" != 0 <=> "vaps" != 0$
- vaps unics $=>$ veps linearment independents $=>$ diagonalitzable  

= Apendix
== Lineals segon ordre <2n_intu>
#link(<2n_lin>)[$<-$ Torna] 

Si pensem la derivada com una aplicació lineal $x' = x$ és equivalent a $x' = A x$ 

== Diagonalització <diagonalitzar>
#link(<matrius>)[$<-$ Torna]
Una matriu quadrada $A$ és diagonalitzable si 
- els vaps són únics o el nombre d'occurrencies és igual al nombre de veps generats per aquest vap
- hi han $n$ veps linearment independents

$ A = P D P^(-1) = (v_1| ...| v_n) 
mat(
  lambda_1, 0, ..., 0;
  0, dots.down, , dots.v;
  dots.v, , dots.down, 0;
  0,dots, 0, lambda_n
)
(v_1| ...| v_n)^(-1)
$
On $v_i$ són els veps d'$A$ i $lambda_i$ els vaps.   

