#import "@typst_template/gay:0.0.1": *
#show: conf.with(colours: catppuccin, one_page: false)

#outline(target: selector.or(heading, figure.where(kind: "theorem")))

#let Re = math.op("Re")
#let Im = math.op("Im")

= Funcions interessants
- $log = ln(abs(z)) + i arg(z) = "Log" + 2k pi i$
- $z^n = |z|^n + arg(z)/n$
- $cos = (e^(i z) + e^(-i z))/2 = sum z^(2n)/(2n)!$
- $sin = (e^(i z) - e^(-i z))/(2i) = sum z^(2n+1)/(2n+1)!$
- $cosh = (e^z + e^(-z))/2$
- $sinh = (e^z - e^(-z))/2$
- $e^z = sum z^n/n!$
- $sum z^n = 1/(1-z)$ per $|z| < 1$sl

= 1. El cos dels nombres complexos
#def(title: "Convergencia Series")[
  $ sum_(k=1)^(oo) z_k $
  - Convergent si:
    $ {sum_(k=1)^(n) z_k }_n < oo $
  - Absolutament convergent
    $ {sum_(k=1)^(n) abs(z_k) }_n < oo $
]
#theorem(title: "Mertens")[
  Si $alpha$ i $beta$ són dues series absolutament convergents
  $ => alpha beta "Convergeixen absolutament" $
  $ sum_(n=0)^(oo) (sum_(k=0)^(n) alpha_k beta_(n-k)) = (sum_(n=0)^(oo) alpha_n)(sum_(n=0)^(oo) beta_n) $ Suma de les sequencies ``` reverse zip product ```
]
#def(title: "Mínim superior")[
  Cota superior mínima per tot el domini
]
#def(title: "Exponencial complexa")[
  $
    e^z := sum_(n=0)^(oo)z^n/n! "Igual en el reals"\
    e^(z) = e^x (cos(y) + i sin(y))
  $
]
Fórmula de De Moivre:
$
  cos(n theta) = Re((e^(i theta))^n) #h(10pt) sin(n theta) = Im(( e^(i theta)^n))
$


= 2. Funcions de variable complexes
== 2.2. Funcions Multiavaluades

#def(title: "Convergencia uniforme")[
  $f_n -> f$ uniformement en $A$ si
  $ sup_(z in A) |f_n (z) - f(z)| -> 0 $
  #tip()[sup és una cota superior de la funció]
]

#theorem(title: "Criteri M de Weierstrass")[
  Tenim una serie de funcions $sum f_n$ on $f_n: A -> CC$ on $|f_n(x)| <= M_n$ amb $sum M_n < oo$ 
  $ => sum f_n "Convergeix absolutament i uniforme en A" $
  #tip()[Estudiar la "longitud del camí" com a funció real]
]

#theorem(title: "Cauchy-Hadamard")[
  Sigui $S = sum_(n>=0) a_n(z-b)^n$ $=> !exists R in [0, + oo]$
  - $S$ convergeix absolutament $forall z in CC$ tq $|z - b| < R$
  - $S$ divergeix $forall z in CC$ tq $|z - b| > R$
  - Si $0 <= r < R$ $S$ convergeix absoluta i uniformement en $|z-b| <= r$. \
    #tip()[La velocitat de convergencia està acotada per $r$]
]

$ 1/R = lim sup root(n, |a_n|) $
$ R = lim_n (|a_n|)/(|a_(n+1)|) $

#theorem(title: "Dirichlet-Abel uniforme")[
  Siguin ${a_n}_(n>=1) -> CC$ i ${b_n}_(n>=1) -> RR$ succecións de funcións. Si una de les seguents condicións és compleixen.
  -  *Dirichlet:* $exists M > 0 "tq" quad |sum_(k = 1)^N a_k(x)| <= M quad forall x in X, N>=1$\
    $b_(n+1)(y) <= b_n(y) forall n>0$ i $b_n(y) -> 0$
    #tip()[Si les sumes parcials de la complexa està fitada i la part real tendeix a $0$ ]
    
  - *Abel:* $sum a_n (x)$ convergeix uniformement en $X$ i $b_n$ és una successió monòtona de funcions reals fitada uniformement en $Y$
  
  $ => a(x)b(y) "convergeix uniformement en" X crossmark Y $
]

#theorem(title: "Abel")[
  Si una sèrie de potències convergeix uniformement en un conjunt $A$ 
  $ => "tendeix uniformement en el con" $
  $ C(A,b) = b + union_(0<=t<=1) t(A-b) $
]

= 3. Derivació complexa i holomorfa
#theorem(title: "Cauchy-Riemann")[
  $ f(x+i y) = u(x + i y) + i v(x + i y) $
  $ cases(
    u_x = v_y,
    u_y = -v_x
  ) $
  $ f' = u_x + i v_x = f_x = partial f $
  $ dash(partial) f = 0 $
]
//#theorem(title: "Regla de la cadena")[
//  $
//  partial(f compose g) = partial f (g) partial g + (dash(partial)f(g))dash(dash(partial)g)
//  $
//]
#theorem(title: "Derivació d'una sèrie de potències")[
  Sigui $S(z) = sum a_n (z-b)^n$. Llavors la sèrie és holomorfa i la seva derivada.
  $ S'(z) = sum n a_n (z-b)^(n-1) $
  té el mateix radi de convergència.
  #tip()[Si una funció és pot expresar com serie de poténcies $=>$ és analítica $=>$ és holomorfa]
]

#theorem(title: "Multiplicació de sèries")[
  Siguin $f$ i $g$ les sumes dues sèries de potències convergents en $D_r(a)$ 
  $ => sum a b "convergeix absolutament en" D_r(a) $
  $ => sum a b = f g $
]

= 4. Integrals de linea i teoria local de Cauchy

#theorem(title: "Desigualtat de Cauchy")[
  $ |f^((n))(a)| <= n!/r^n sup_(abs(z-a) = r) |f(z)| quad n>=0 $
]

#def(title: "Longitud d'una corba")[
  $ L(gamma) = integral_a^b |gamma'(t)| d t $
]

#def(title: "Integrals")[
  #def(title: "Integral de complexos")[
    $ integral_a^b f(z) d z = integral_a^b Re(f(z)) d z + i integral_a^b Im(f(z)) d z $
  ]
  #def(title: "Integral sobre corbes")[
    $ integral_gamma f(z) d z = integral_a^b f(gamma(t)) gamma'(t) d t $
    $ integral_gamma f(z) |d z| = integral_a^b f(gamma(t)) |gamma'(t)| d t $
    #tip()[Si recorrem la corba en sentit invers el signe canvia.]
  ]
]

#tip()[
  Si $gamma$ és un camí tancat en $Omega$ i $f$ té primitiva holomorfa en $Omega$
  $ => integral_gamma f(z) d z = 0 $
  Si $f$ té primitiva holomorfa en $Omega$ doncs la integral sobre una corba només depèn del punt inicial i final de la corba.
]

#theorem(title: "Cauchy")[
  #theorem(title: "Cauchy-Goursat")[
    Sigui $p in Omega$ i $f in cal(C)(Omega) union H(Omega\\{p})$
    $ => integral.cont_(partial T) f(z) d z = 0 quad forall "triangle" T subset Omega $
  ]
  #theorem(title: "Cauchy per oberts convexos")[
    Sigui $Omega$ un obert convex i $p in Omega$ i $f in cal(C)(Omega) union H(Omega\\{p})$
      $ => f "té primitiva holomorfa en" Omega $
      $ => integral.cont_gamma f(z) d z = 0 quad forall gamma "camí tancat en" Omega $
  ]
]

#theorem(title: "Formula Integral de Cauchy")[
  #theorem(title: "FIC")[
    Sigui $f in H(Omega)$
    $ => f^((n))(z_0) = n!/(2 pi i) integral_(abs(z-a) = r) f(z)/(z-z_0)^(n+1) d z quad forall |z_0 - a| < r $
  ]

  #theorem(title: "FIC per camins")[
    Sigui $Omega$ obert convex, $gamma$ camí tancat d'$Omega$ i $f in H(Omega)$
    $ => 1/(2 pi i) integral_gamma f(z)/(z - z_0) d z = f(z_0) "Ind"(gamma, z_0) \
    => f(z_0) = 1/(2 pi i "Ind"(gamma, z_0)) integral_gamma f(z)/(z - z_0) d z \
    => 1/(2 pi i) integral_gamma (f(z)-f(z_0))/(z - z_0) d z = 0  $

    $ "Ind"(gamma, z_0) = 1/(2 pi i) integral_gamma (d z)/(z - z_0) $
  ]
]

// TODO: Maybe fer Propietat de la mitjana

#theorem(title: "Desenvolupament local en sèrie de potències")[
  Tota funció holomorfa en $Omega$ és localment una sèrie de potències on.
  $ a_n = 1/(2 pi i) integral_(abs(w-a) = r) f(w)/(w-a)^(n+1) d w quad forall r in Omega $
]

#tip()[
  Si $f in H(Omega) => f in cal(C)^oo$ 
]

#theorem(title: "Liouville")[
  Tota funció entera i fitada és constant
]

#tip()[
  Si $f$ és entera serà constant si (no exhaustiva):
  - $Re(f) >= 0$ 
  - $abs(f) >= 1$
  - $Im(f) <= 1$
  - $Re(f)$ no té zeros
]

#theorem(title: "fonamental de l'algebra")[
  Sigui $P$ un polinomi holomorf no constant. Hi ha $z_0 in CC$ tq $P(z_0) = 0$
  #tip()[Tots polinomis tenen algun zero]
  #tip()[Un polinomi de grau $n$ té $n$ arrels complexes]
]

#theorem(title: "Morera")[
  Sigui $f in cal(C)(Omega)$ Si per tot triangle $T subset Omega$ és té $integral_(partial T) f(z) d z = 0$
  $ => f "és holomorfa en" Omega $
]

#tip()[Si $f in cal(C)$ és holomorfa en $Omega\\{p}$ és holomorfa en $Omega$]
#tip()[Cauchy-Goursat és un $<==>$ ]

#theorem(title: "Principi de reflexió de Scwarz")[
  Si tenim una funció $g$ holomorfa a $Omega$ als imaginaris positius, podem definir una funció $f$ piecewise que serà holomorfa en tot $Omega$
  $ 
    f(z) = cases(
    g(z) quad "si" z in Omega_+, 
    g(x) = lim_(Omega_+ in.rev z -> x) g(z) quad "si" x in RR inter Omega,
    dash(g(dash(z))) quad "si" z in Omega_-
    )
  $
]

#theorem(title: "Weierstrass")[
  Sigui ${f_n}$ una successió de funcions $H(Omega)$:
  $ f_n --> f "uniformement" ==> cases(
    f in H(Omega),
    f'_n --> f' "uniformement"
  ) $
]

// #theorem(title: "Derivació sote el signe d'integració")[
//
// ]

#theorem(title: "Multiplicitats")[
  Sigui $f in H(Omega)$ amb $f eq.triple.not 0$. Per a tot $z_0 in Z(f)$ hi ha un únic $m in NN$ (anomenat l’ordre o multiplicitat del zero z0) de manera que 
  $ f(z) = (z - z_0)^m g(z), quad z in Omega $
  on $g in H(Omega)$ amb $g(z_0) != 0$.
]

#def(title: "Punt d'accumulació")[
  $z_0$ és un punt d'acumulació d'un conjunt $A$ si hi ha una successió $(z_n)_n subset A\\{z_0} "amb" z_n -> z_0$

  Es un punt pel qual alguna successió tendeix a ell.
  #tip()[L'única manera que podria no tenir successió és si és un punt aïllat]
]

#theorem(title: "Principi de prolongació analítica")[
  #tip()[Si cada zero de la funció té un voltant on tot és zero doncs tota la funció és zero]

  #tip()[Si $h: f = g$ té un punt d'acumulació doncs $f eq.triple g$]
]

#theorem(title: "Principi del modul màxim")[
  Sigui $f in H(Omega)$

  Si $|f|$ té un màxim absolut en $Omega$ $=>$ $f$ és constant.
]

#def(title: "Funció oberta")[
  $f: X -> Y$ és una funció oberta si per qualsevol $U$ obert $f(U)$ és obert.
]

#theorem(title: "Teorema de l'aplicació oberta")[
  Sigui $f in H(Omega)$ no constant.
  $ => f "és oberta" $
]

