// #import "lib.typ": *
//#show: conf

#set par(
  justify: true,
)

#show heading: it => math.bold(it)

#set heading(offset: 1, numbering: (..nums) => {
  let midmarker = "."
  let endmarker = ")"
  let nums_len = nums.pos().len()
  let (i, num) = nums.pos().enumerate().last()
  let marker = if nums_len != 2 { endmarker } else { midmarker }
  let num-rep = numbering(if i == 1 { "1" } else { "a" }, num)
  [#num-rep#marker]
})

= Equacions Reduïbles
*Considereu l'equació
$ t^2 x'' + 7t x' + 5x = t $*
== Trobeu l'equació diferencial que satisfà $y(t)$ quan $y(t) = t x(t)$

$ x(t) = y(t)/t $
$
x' &= (y't - y)/t^2 \
x'' &= ((y''t + y' - y')t^2 - (y't - y) 2t)/t^4 \ &= (y''t^2 - 2y't + 2y)/t^3
$

Substituïm a l'equació original:
$
(y''t^2 - 2y't + 2y)/t + 7(y't - y)/t + 5 y/t = t <==> \
y''t^2 - 2y't + 2y + 7y't - 7y + 5y = t^2 <==> \
#rect[$y''t + 5y' = t$]
$

== Definint ara $z(t) = y′(t)$ demostreu que $z(t)$ satisfà una equació diferencial lineal de primer ordre.

Agafant $z(t) = y'(t)$, tenim que $z'(t) = y''(t)$.
Substituïm a l'equació trobada a l'apartat anterior:
$
y''t + 5y' = t <==> #rect[$ z't + 5 z = t $] \
$

== Trobeu $z(t)$ i utilitzeu-la per a trobar la solució general de l’equació inicial.
$
z'_h t + 5 z_h = 0 <==> (d z_h) / z_h = -5 / t d t <==> \
ln(z_h) = -5 ln(t) + C <==> \
z_h = C/t^5
$
Trobem la particular $z_p$. Sigui $k(t) = C$
$
z_p = k(t)/t^5 quad z'_p = k'(t)/t^5 - 5 k(t)/t^6
$
Substituïm a l'equació de $z(t)$:
$
(k'(t)/t^5 - 5 k(t)/t^6) t + 5 k(t)/t^5 = t <==> (k'(t))/t^4 = t <==> \
k'(t) = t^5 <==> k(t) = t^6/6
$
Per tant,
$
z_p (t) = (t^6/6)/t^5 = t/6
$

Finalmnent, la solució general de $z(t)$ és:
$
z(t) = z_h + z_p = C/t^5 + t/6 = y'(t)
$
Integrant:
$
y(t) = integral C/t^5 + t/6 dif t = -C/(4 t^4) + t^2/12 + D
$
Finalment, recordant que $x(t) = y(t)/t$, obtenim:
$ x(t) = -C/(4 t^5) + t/12 + D/t $

== Quins són els valors de $a$ i $b$ que fan que el mètode descrit us permet resoldre l'equació $ t^2 x'' + a t x' + b x = f(t) $

Sigui $x(t) = y(t)/t$ com abans. Substituïm a l'equació donada:
$
x = y/t quad x' = (y't - y)/t^2 quad x'' = (y''t^2 - 2y't + 2y)/t^3
$
Substituïm a l'equació donada:
$
t^2 (y''t^2 - 2y't + 2y)/t^3 + a t (y't - y)/t^2 + b y/t = f(t) <==> \
y''t^2 - 2y't + 2y + a y't - a y + b y = f(t) t <==> \
y''t^2 + (a - 2) y't + (b - a + 2) y = f(t) t
$

Veiem que necessitem que el coeficient de $y'$ sigui 0, és a dir, $b - a + 2 = 0$.

= Equacions d'Euler
*Una equació diferencial
$ sum_(i=0)^n a_i t^i x^((n)) = 0 $
S'anomena d'Euler. Aquestes equacions es poden resoldre usant el cavi $x(t) = x(u)$ amb $t = e^u$, ja que la nova equació és de coeficients constants.*

== Trobeu la solució de l'equació diferencial $t^2 x'' + 2t x' - 2x = 0$ amb $x(1) = 0$ i $x'(0) = 1$. 

Fem el canvi de variable $t = e^u <==> dif t = e^u dif u <==> u = ln(t)$

$
z(u) = x(e^u)
$
$
(dif z)/(dif t) = (dif z)/(dif u) (dif u)/(dif t) = z' / e^u
$

//
// $
// dot.double(x) + 2 dot(x) - 2 x = 0
// $
// La solució característica és:
// $
// lambda^2 + 2 lambda - 2 = 0 <==> cases(
//   lambda_1 = -1 + sqrt(3),
//   lambda_2 = -1 - sqrt(3)
// )
// $
// Per tant, la solució general és:
// #let l1 = $-1 + sqrt(3)$
// #let l2 = $-1 - sqrt(3)$
// $
// x(u) = k_1 e^((l1) u) + k_2 e^((l2) u) \
// x(t) = k_1 t^l1 + k_2 t^l2 \
// x'(t) = k_1 (l1) t^(-2 + sqrt(3)) + k_2 (l2) t^(-2 - sqrt(3))
// $
// $
// x(1) = k_1 + k_2 = 0 \
// x'(1) = k_1 (l1) + k_2 (l2) = 1 \
//
// k_1 = -k_2 \
// k_1 (l1 - (l2)) = 1 <==> k_1 = 1 / (l1 - (l2)) = sqrt(3) / 6 \
// k_2 = -sqrt(3) / 6 \
// $
// Finalment, la solució és:
// $
// x(t) = sqrt(3)/6 t^(-1 + sqrt(3)) - sqrt(3)/6 t^(-1 - sqrt(3))
// $

== Una alternativa és buscar una base de solucions a partir de solucions linealment independents de la forma $x(t) = t^k$ amb $k$ una constant. Comproveu que obteniu la mateixa solució que amb el canvi suggerit.

Substituïm $x(t) = t^k$ a l'equació donada:
$
t^2 (k (k - 1) t^(k - 2)) + 2 t (k t^(k - 1)) - 2 t^k = 0 <==> \
k (k - 1) t^k + 2 k t^k - 2 t^k = 0 <==> \
(k^2 + k - 2) t^k = 0 <==> k^2 + k - 2 = 0 \
<==> cases(
  k_1 = 1,
  k_2 = -2
)
$
Per tant, la solució general és:
$
x(t) = C_1 t^1 + C_2 t^(-2)
$

= Equacions de Bernouilli
*L'equació $ x' + a(t) x = b(t) x^n $ es pot resoldre usant el canvi de variable $y=x^(1-n)$.*
== Comproveu que l'equació diferencial $t x' = x + 2t x^2$ es transforma, amb el canvi donat, a $y' + y/t = -2$. Una equació que es pot resoldre ja que és lineal.

En el nostre cas $n = 2$
$ x = y^(-1) quad x' = y^(-2)y' $
Substituïm a l'equació donada:
$
t (y^(-2)y') = y^(-1) + 2t (y^(-2)) <==> \
t y' = y + 2t <==> \
y' + y/t = -2
$

== Resoleu l'equació $t^3 x' = 2t^2 x + x^3$.
$ x' - 2x/t = 1/t^3 x^3 $
En el nostre cas $n = 3$
$ x = y^(-1/2) quad x' = -1/2 y^(-3/2) y' $
Substituïm a l'equació donada:
$
t^3 (-1/2 y^(-3/2) y') = 2t^2 y^(-1/2) + y^(-3/2) <==> \
-1/2 t^3 y' = 2t^2 y + 1 <==> \
y' - 4 y / t = -2 / t^3
$

= Equacions de Riccati
*L'equació $ x' = a_0(t) + a_1(t)x + a_2(t)x^2 $ es pot resoldre usant una solució explícita $alpha(t)$ usant el canvi $x(t) = alpha(t) + 1/y(t)$.*

== Comproveu que $alpha(t) = t$ és una solució de l'equació $x' + t x^2 - (2t^2 + 1)x + t^3 + t - 1 = 0$ i useu-la per a trobar la solució general.

Substituïm $alpha(t) = t$ a l'equació donada:
$ x(t) = t + y^(-1) quad x'(t) = 1 - y^(-2)y' $
Substituïm a l'equació donada:
$
1 - y^(-2)y' + t (t + y^(-1))^2 - (2t^2 + 1)(t + y^(-1)) + t^3 + t - 1 = 0 <==> \
- y^(-2)y' + t^3 + 2t^2 y^(-1) + t y^(-2) - 2t^3 - 2t^2 y^(-1) - t - y^(-1) + t^3 + t = 0 <==> \
y' + y = t 
$
Solucionem l'equació homogènia:
$
y'_h + y_h = 0 <==> (dif y_h)/(dif t) = -y_h <==> (dif y_h)/y_h = - dif t <==> \
ln(y_h) = -t + C <==> \
y_h = C e^(-t)
$
...

== Resoleu l'equació $(t^2 x^2 + 1) dif t + 2t^2 dif x = 0$ usant una solució de la forma $alpha(t)=a/t$.


= Wronskians
*És sabut que $n$ funcions $x_i(t)$ per $i = 1,..., n$ són solucions linealment independents d'una equació $a_n (t) x^((n)) + ... + a_1 (t) x' + a_0(t) x = 0$ si el Wronskià
$
W(x_1, ..., x_n)(t) = mat(delim: "|",
  x_1, ..., x_n;
  x'_1, ..., x'_n;
  dots.v, dots.down, dots.v;
  x^((n-1))_1, ..., x_n^((n-1))
) != 0
$
A més, tota solució d'equació diferencial s'escriu de la forma $x(t) = sum_(i=1)^n C_i x_i(t)$ per a constants $C_i$.*

== Comproveu que $t^3$ i $t^4$ són solucions linealment independents a $(0, ∞)$ de l’equació $t^2x′′ − 6t x′ + 12x = 0$.
Calculem el wronskia per veure si són linealment independents.
$ W(t^3,t^4) = mat(delim: "|",
  t^3,  t^4;
  3t^2, 4t^3;
) = 4t^6 - 3t^6 = t^6 $
$ t in (0, oo) "per tant" t^6 > 0 $
Per tant les solucións son linealment independents


== Doneu una equació diferencial d’ordre 2 que tingui $cos(t^2)$ i $e^t$ com a solucions linealment independents. Quin és l’interval de definició de les solucions? I de l’equació?
Si $cos(t^2)$ i $e^t$ són solucións doncs $x = c$

(c) Doneu una equaci´o diferencial d’ordre 2 que tingui log(t) i exp(t) com a solucions linealment
independents. Quin ´es l’interval de definici´o de les solucions? I de l’equaci´o?
(d) Trobeu una equaci´o diferencial d’ordre m´ınim que tingui per soluci´o nom´es les combinacions
lineals de t, t3, t4. Quin ´es el domini de les solucions i el de l’equaci´o?
(e) L’equaci´o de l’apartat anterior, ´es de coeficients constants? Si ho fos? Quines funcions ens
caldria afegir per a obtenir una base de solucions? Quin seria el domini de definici´o? Quina
´es l’equaci´o?
