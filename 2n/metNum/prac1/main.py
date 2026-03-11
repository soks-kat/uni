from met import *
import argparse
import argcomplete
from sympy import Basic, sympify, symbols

def main(
    metode: str,
    funcio: str,
    divisions: int,
    inici: float,
    final: float,
    intervals: int,
) -> None:
    x = symbols('x')
    f: Basic = sympify(funcio)
    m = divisions
    a = inici
    b = final
    I = intervals

    error = 0
    match metode:
        case 'txebyshew':
            print("Per Txebyshew el valor de m és 1")
            resultat = newton_cotes(f, a, b, 1)
            error = error_newton_cotes(f, a, b, 1)

        case 'sympson':
            print("Per Sympson el valor de m és 2")
            resultat = newton_cotes(f, a, b, 2)
            error = error_newton_cotes(f, a, b, 2)

        case 'newton_cotes': 
            if not 1 <= m <= 4:
                print("Per Newton-Cotes el valor de m ha d'estar entre 1 i 4")
                m = int(input("m: "))

            resultat = newton_cotes(f, a, b, m)
            error = error_newton_cotes(f, a, b, m)

        case 'newton_cotes_composta': 
            if not 1 <= m <= 4:
                print("Per Newton-Cotes composta el valor de m ha d'estar entre 1 i 4")
                m = int(input("m: "))

            resultat = newton_cotes_composta(f, a, b, m, I)

        case 'gauss_legendre': 
            if a != -1 or b != 1:
                print("Per Gauss-Legendre el rang ha de ser [-1, 1]")
                a = -1
                b = 1

            resultat = gauss_legendre(f, m)
            error = error_gauss_legendre(f, m)

        case 'gauss_txebyshew':
            if a != -1 or b != 1:
                print("Per Gauss-Txebyshew el rang ha de ser [-1, 1]")
                a = -1
                b = 1

            resultat = gauss_txebyshew(f, m)
            error = error_gauss_txebyshew(f, m)

        case _:
            return

    print(f"Integrant {funcio} de {a} a {b} usant {metode} s'ha obtingut:")
    print(f"Resultat: {resultat} amb un error de {error}")
    return

if __name__ == '__main__':
    # CLI Commands
    parser = argparse.ArgumentParser(
        description="Métodes numerics d'integració",
        usage='./main.py metode funcio [options...]',
    )
    _ = parser.add_argument(
        'metode',
        help='Quin métode usar',
        choices=['txebyshew', 'sympson', 'newton_cotes', 'newton_cotes_composta', 'gauss_legendre', 'gauss_txebyshew'],
    )
    _ = parser.add_argument(
        'funcio',
        default='x**2',
        help='Quina funció evaluar',
    )
    _ = parser.add_argument(
        '-m',
        '--divisions',
        default='10',
        type=int,
        help='Select purity measure algorithm',
    )
    _ = parser.add_argument(
        '-a',
        '--inici',
        default='-1',
        type=float,
        help='Inici del rang que integres',
    )
    _ = parser.add_argument(
        '-b',
        '--final',
        default='1',
        type=float,
        help='Final del rang que integres',
    )
    _ = parser.add_argument(
        '-i',
        '--intervals',
        default='5',
        type=int,
        help="Numero d'intervals per Newton-Cotes composta",
    )

    argcomplete.autocomplete(parser)
    args = parser.parse_args()
    main(**vars(args))
