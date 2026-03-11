from math import cos, pi, sqrt
from typing import Callable
from numpy import ma
from sympy import Basic, Expr, symbols, diff, factorial, Interval, maximum, sympify, solve

x = symbols('x')

def newton_cotes(f: Basic, a: float, b: float, m: int) -> float:
    resultat: float = 0
    alpha: list[list[float]] = [[1/2,1/2], [1/3,4/3,1/3], [3/8,9/8,9/8,3/8], [14/45,64/45,24/45,64/45,14/45]]
    xk: float = a
    h: float = (b - a)/ m
    for i in range(m+1):

        resultat += alpha[m-1][i] * float(f.subs(x, xk))
        xk += h

    return resultat * h

def error_newton_cotes(f: Basic, a: float, b: float, m: int) -> float:
    k: list[float] = [-1/6, -4/15, -9/10, -128/21]
    p = m
    if (m % 2) == 0:
        p += 1

    # df = lambdify((x),diff(f(x), x, p+1),"numpy")
    df = diff(f, x, p)

    domain = Interval(a, b)
    maxim = maximum(df, x, domain)

    error = k[m]/factorial(p+1) * maxim * (b-a)**(p+2)

    return error

def newton_cotes_composta(f: Basic, a: float, b: float, m: int, I: int) -> float:
    resultat: float = 0
    h: float = (b - a)/I
    x: float = a
    x2: float = x + h
    for i in range(I):

        resultat += newton_cotes(f, x, x2, m)
        x += h
        x2 += h

    return resultat

def error_newton_cotes_composta(f: Basic, a: float, b: float, m: int, I: int) -> float:
    k: list[float] = [-1/6, -4/15, -9/10, -128/21]
    p = m
    if (m % 2) == 0:
        p += 1

    df = diff(f, x, p)

    domain = Interval(a, b)
    maxim = maximum(df, x, domain)

    error = k[m]/factorial(p+1) * maxim * (b-a)/m * ((b-a)/(m*I))**(p+1)

    return error

#TODO: Polinomis Gauss
#TODO: Formula Gaussiana

def polinomi_ortogonal_legendre(k: int, psi: list[Expr]) -> Expr:
    if k == 0:
        psi[0] = sympify(1)
        return psi[0]
    if k == 1:
        psi[1] = sympify(x)
        return psi[1]

    if psi[k] is not None:
        return psi[k]

    psi_k_1 = polinomi_ortogonal_legendre(k-1, psi)
    psi_k_2 = polinomi_ortogonal_legendre(k-2, psi)

    psi_k = (2*k - 1)/k * x * psi_k_1 - (k -1)/k * psi_k_2
    psi[k] = psi_k

    return psi_k

def gauss_legendre(f: Basic, m: int) -> float:
    resultat: float = 0
    psi: list[Expr|None] = [None for _ in range(m+2)]
    psi_m1 = polinomi_ortogonal_legendre(m+1, psi)
    dpsi_m1 = diff(psi_m1, x, 1)
    nodes = sorted(solve(psi_m1, x))

    for i in range(m + 1):
        weight = float(2/((1 - nodes[i]**2) * dpsi_m1.subs(x, nodes[i])**2))
        resultat += weight * float(f.subs(x, nodes[i]))

    return resultat

def error_gauss_legendre(f: Basic, m: int) -> float:
    error: float = 0
    df = diff(f, x, 2*m + 2)

    domain = Interval(-1, 1)
    maxim = float(maximum(df, x, domain))
    constant = (2**(2*m + 3) * (factorial(m + 1))**4)/((2*m + 3) * (factorial(2*m + 2))**3)
    error = float(maxim * constant)

    return error

def gauss_txebyshew(f: Basic, m: int) -> float:
    resultat: float = 0
    for i in range(m + 1):
        resultat += float(f.subs(x, cos((pi * (1 + 2*i))/(2 * (m + 1)))))

    return resultat * pi/(m + 1)

def error_gauss_txebyshew(f: Basic, m: int) -> float:
    df = diff(f, x, 2*m + 2)

    domain = Interval(-1, 1)
    maxim = maximum(df, x, domain)

    error = pi/(2**(2*m + 1) * factorial(2*m + 2)) * maxim

    return error
