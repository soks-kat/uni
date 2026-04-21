#import "@typst_template/gay:0.0.1": *
#show: conf

= Minims
== Minim d'una funció
*Condició necesària:* $nabla f(x^*) d = 0$ i $f$ semidefinida positiva\
*Condició suficient:* $d^T nabla^2(x^*)d > 0 <==> f$ definida positiva

Si $f$ és convexa doncs les necesaries son suficients i els minims locals són globals

== Minims amb restriccións
*Condició necesària:* $nabla f(x^*) + lambda nabla h(x^*) + mu nabla g(x^*) = 0$\
Basically the equation says that if $nabla f$ is parallel to $nabla$ restrictions then it is either minimum or maximum. Of the two directions we can move on in the restrictions, if they are not pareallel to $f$ then they are guaranteed to shrink $f$

- Find mins within region, therefore inequalities don't apply so you just find $"min"(f)$
- Test that they are actually in the region
- Check points in the boundaries
- Check for different combinations of boundaries

*Condició suficient:* $M(x^*) = nabla^2 f(x^*) + sum_(i = 1)^m h_i (x^*) + sum_(i = 1)^m g_i (x^*)$ definida positiva

= Ajust de funcións
Aquest métode tracta d'aproximar la funció d'alguna forma (usant les derivades de la funció) i usar aquesta aproximació per trobar el mínim més ràpid.

== Newton
== Posició falsa
== Ajust quadratic de tres punts

= Bracketing
Aquest métode tracta d'anar acotant un interval on saps que està el minim. Sol ser més lent en convergir
== Fibonacci
== Raó àurea

== Brent
