#import "@typst_template/gay:0.0.1": *
#show: conf

= Errors
== Error tipus I <alpha>
També conegut com fals positiu o $alpha$. Es la probabilitat de rebutjar $H_0$ quan realment era veritat (sota la suposició $H_0$ la probabilitat d'estar per sobre el llindar). Generalment és calcula el llindar per una $alpha$ fixada.
#image("img/def_alpha.png", width: 50%)

== Error tipus II <beta>
També conegut com fals negatiu o $beta$. Es la probabilitat d'"acceptar" $H_0$ quan realment és falça (sota la suposició $H_1$ la probabilitat d'estar per sota el llindar). Es negativament relacionada amb $alpha$ $(alpha arrow.b quad => quad beta arrow.t)$. Aquest és calcula un cop calculat el llindar.
#image("img/def_beta.png", width: 70%)

== Potencia
La habilitat de diagnosticar positius. La probabilitat de rebutjar $H_0$ quan aquesta és falça (sota la suposició $H_1$ la probabilitat d'estar per sobre del llindar). També és calcula amb $"potencia" = 1 - beta$
#image("img/def_potencia.png", width: 70%)

= Neyman-Pearson
Donada una mostra $X$ i dues hipotesis $H_0$ i $H_1$ les quals corresponen dues distribucións de probabilitat $f_0$ i $f_1$
Es fa la ratio de versemblances (per cada realització de la mostra és calcula la probabilitat de conseguir aquest valor sota la hipotesis corresponent)
$ Lambda(X) = L(x;theta_1)/L(x;theta_0) = product_(i=0)^n (f_1(x_i))/(f_0(x_i)) $
En general aquí és farà alguna transformació a aquest productori per tal de tenir un estadistic amb una distribució conneguda.

Es calcula un llindar $K_alpha$ tal que #link(<alpha>)[l'error de tipus I] sigui fixat a un valor concret $alpha$.
Per tant el que volem és trobar $ K_alpha$ tal que $  P(Lambda(theta_0) >= k_alpha)<=alpha <==> P(Lambda(theta_0)<=k_alpha) >= 1- alpha $

- Si el teu estadistic mostral está per sota de $K_alpha$ $=>$ no rebutjes la hipotesis nula.
- Si el teu estadistic mostral está per sobre de $K_alpha$ $=>$ rebutjes la hipotesis nula.
