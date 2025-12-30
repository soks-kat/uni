#set math.equation(numbering: "(1)")
#show: body => {
  for elem in body.children {
    if elem.func() == math.equation and elem.block {
      let numbering = if "label" in elem.fields().keys() { "(1)" } else { none }
      set math.equation(numbering: numbering)
      elem
    } else {
      elem
    }
  }
}
Marina Catalan

NIU: 1752407
= Problema 1
Volem evaluar la funció següent al punt $x_0 = 1,2 times 10^(-5)$
$ f(x) = cases((1-cos(x))/x^2 #h(10pt)&"si" x!=0, 1/2 &"si" x=0) $ <eq:eq1>

=== a)
En el resultat de la funció en presició simple dona $0$ i el resultat de la funció en presisió doble dona $0.49999973974$. Aquesta discrepancia en resultat és dona per un error de cancelació entre el $1$ i el $cos(x)$.

=== b)
Per minimitzar aquest error es pot canviar la formula.
Sabent que $cos(x) = 1-2sin^2(x)$ podem trobar $ (1-cos(x))/x^2 = (2sin^2(x/2))/x^2 $<eq:eq1>

=== c)
En aquesta nova formula ja no és dona l'error de cancelació i s'obté el següent resultat en presició simple: $0.5$

= Problema 2
La solució de l'equació quadratica $ a x^2+b x+c=0 #h(30pt) a!=0 $
Es dona per la formula $ x= (-b plus.minus sqrt(b^2-4a c))/(2a) $<eq:eq1>

=== b)
Si $b^2 >> 4a c$ tenim $sqrt(b^2-4a c) approx b$ i és genera una cancelació en el cas de $x= (-b plus sqrt(b^2-4a c))/(2a)$

=== c)
Per tant s'ha de multiplicar pel conjugat per trobar una formula alternativa.
$ (2c)/(-b-sqrt(b^2-4a c)) $<eq:eq1>

Per $a=3, b=10000000$ i $c=-2$ en presició simple un dels resultats te error de cancelació i dona un 0. I amb la formula proposada dona $2e-7$.

I per $a=3, b=10000000000$ i $c=-2$ en presició doble un dels resultats te el mateix error de cancelació i dona un 0. I amb la formula proposada dona $2e-10$

= Problema 3
Formula per variança mostral:
$ s^2_n=1/(n-1) sum^n_(i=1) (x_i-overline(x))^2, " on " overline(x)=1/n sum^n_(i=1) x_i $ <eq:eq1>
Formula alternativa:
$ s^2_n=1/(n-1)(sum^n_(i=1) x^2_i-1/n (sum^n_(i=1)x_i)^2) $<eq:eq1>

=== b)
Donat el vector $x={10000, 10001, 10002}^T$\
Formula 5:\
Simple = 1, doble = 1\
Formula 6:\
Simple = 0, doble = 1\
Es pot veure que en l'equació 6 és produeix errors per la presició simple. Aquest error és dona per una cancelació entre $sum^n_(i=1) x^2_i-1/n (sum^n_(i=1)x_i)^2$ i s'amplifica si els termes del vector son molt propers entre sí.

=== c)
Per un vector amb variació $1e 3$ la primera formula dona variança de $1.01514e-6$ i la segona de 0.

Per un vector amb variació $1e 5$ la primera formula dona variança de $1.000000677e-10$ i la segona de 0.

=== d)
Podem veure que per variançes molt petites $ sum^n_(i=1) x^2_i approx 1/n (sum^n_(i=1)x_i)^2 $ I per tant és cancelen en l'equació 6 aquest problema no és dona en l'equació 5 i per tant aquesta és més fiable.

= Problema 4
$ sum^infinity_(k=1) 1/k^2=pi^2/6 $<eq:eq1>

=== c)
Per ser més concís en aquest exercici només epcriuré els resultats per precisió simple.

Creixent: 1.6447253, decreixent: 1.6448841

Es pot veure que en la suma decreixent hi ha més presició degut a que en creixent estàs sumant un número infim comparat amb el 1. El efecte de sumar un nombre petit a un nombre molt més gran que si mateix pot ser negligible, però sumar un nombre petit a un altre nombre petit sempre tindrà effecte.

Una formula alternativa és $ sum^infinity_(k=1) (2(-1)^(k+1))/k^2 $<eq:eq1>
Amb aqusta nova formula tenim.

Creixent: 1.6449342,  decreixent: 1.6449341

La formula 8 dona un resultat molt millor que amb la formula 7 quan comparat amb el valor desitjat de 1.6449340.

= Conclusions
Aquesta practica ha demostrat l'importància d'evitar restar valors molt proxims degut al perill de trobar errors de cancelació. S'ha vist l'importància de trobar funcions alternatives que evitin aquests problemes.

També ha mostrat que no es bo sumar termes amb molts ordres de magnitud de diferéncia. I que canviar el ordre en que és fan les operacións pot ajudar en aquest sentit.
