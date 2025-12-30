#grid(
  columns: (1fr, 1fr),
  align(left)[
    Marina Catalan
  ],
  align(right)[
    NIU: 1752407
  ]
)
#set math.mat(
  column-gap: 2em,
)

= Problema 1
Fer una descomposició LU d'una matriu $A$ per tal de facilitar la calculació de la seva determinant.

Tenim que si $A = L U$ doncs $det(A)=det(L) det(U)$ i que el determinant d'una matriu triangulat és la multiplicació dels valors, ademés sabem per definició que la diagonal de $L$ són uns, per tant $det(A)$ iguala la multiplicació dels valors de la diagonal de U.

=== Matriu A
$det(A)=288$
$ 
L = mat(
  1,0,0,0;
  1,1,0,0;
  1,3,1,0;
  1,7,6,1;
)
quad quad quad quad 
U=mat(
  1,2,3,4;
  0,2,6,12;
  0,0,6,24;
  0,0,0,24;
)
$

=== Matriu B
$det(B)=7$
$ L = mat(
  1,0,0,0,0;
  1,1,0,0,0;
  0,1,1,0,0;
  0,0,0.5,1,0;
  0,0,0,0.285714,1;
)
quad quad quad quad 
U=mat(
  1,1,0,0,0;
  0,1,1,0,0;
  0,0,2,1,0;
  0,0,0,3.5,1;
  0,0,0,0,4.71429;
)
$

#set math.mat(column-gap: 0.4em)

= Problema 2
=== Mètode de Jacobi
Numero d'iteracións: 17
#h(1em) Resultat $x=mat(1,2,-0.999999)$

=== Mètode de Gauss-Seidel
Numero d'iteracións: 2
#h(1em) Resultat $x=mat(1,2,-1)$

Com podem veure amb el mètode de Gauss-Seidel funciona amb moltes menys iteracións que el de Jacobi aixó és degut a que el radi espectral és més baix.
