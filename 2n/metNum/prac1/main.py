from operator import ne
from met import *
import argparse
from tabulate import tabulate
from sympy import Basic, sympify, symbols

def main(
    metodes: list[str],
    funcio: str,
    punts: int,
    inici: float,
    final: float,
    intervals: int,
) -> None:
    x = symbols('x')
    f: Basic = sympify(funcio)
    m = punts-1
    a = inici
    b = final
    inter = intervals

    resultats: dict[str, tuple[float, float]] = {}
    resultats[''] = ("Resultats:", "Error:")
    
    if metodes == []:
        print('''
    Quin metode vols utilitzar?
    ---------------------------
        1. Trapezis
        2. Simpson
        3. Newton-Cotes
        4. Newton-Cotes composta
        5. Gauss-Legendre
        6. Gauss-Txebyshew
    Si vols més d'un escriu els numeros separats per commes: 1, 2, 3
''')
        opcions: list[str] = ['trapezis', 'sympson', 'newton_cotes', 'newton_cotes_composta', 'gauss_legendre', 'gauss_txebyshew']
        metode_str: str = input("\tMetode: ")
        metodes_idx: list[int] = [int(x.strip()) for x in metode_str.split(",")]
        metodes = [opcions[idx] for idx in metodes_idx]
        print(metodes)

        print('''
    Quina funció vols evaluar?
    -------------------------- ''')
        f = sympify(input("\tFunció: "))
        print(f)

        if not ('gauss_legendre' in metodes or 'gauss_txebyshew' in metodes):
            print('''
    Quin rang vols uitilitzar?
    -------------------------- ''')
            a = float(input("\ta: "))
            b = float(input("\tb: "))
        else:
            a = -1
            b = 1

        if not ('trapezis'or 'sympson') in metodes:
            print('''
    Amb quants punts vols evaluar-ho?
    --------------------------------- ''')
            m = int(input("\t Punts: ")) - 1

        if 'newton_cotes_composta' in metodes:
            print('''
    Amb quants intervals vols evaluar-ho?
    ------------------------------------- ''')
            inter = int(input("\tIntervals: "))

    for metode in metodes:
        match metode:
            case 'trapezis':
                resultats['trapezis'] = (newton_cotes(f, a, b, 1), error_newton_cotes(f, a, b, 1))

            case 'sympson':
                resultats['sympson'] = (newton_cotes(f, a, b, 2), error_newton_cotes(f, a, b, 2))

            case 'newton_cotes': 
                if len(metodes) == 1 and not 1 <= m <= 4:
                    print("Per Newton-Cotes el valor de m ha d'estar entre 1 i 4")
                    m = int(input("m: "))

                resultats['newton_cotes'] = (newton_cotes(f, a, b, m), error_newton_cotes(f, a, b, m))

            case 'newton_cotes_composta': 
                # if len(metodes) == 1 and not 1 <= m <= 4:
                #     print("Per Newton-Cotes composta el valor de m ha d'estar entre 1 i 4")
                #     m = int(input("m: "))
                #
                # if len(metodes) == 1:
                #     print(f"\nIntegrant {f} de {a} a {b} usant newton_cotes_composta amb {inter} intervals s'ha obtingut:\n")
                #     resultats_c: list[tuple[int, float, float]] = []
                #     for i in range(1, inter+1):
                #         resultats_c.append((i, newton_cotes_composta(f, a, b, m, inter), error_newton_cotes_composta(f, a, b, m, inter)))
                #
                #     print(tabulate(resultats_c, headers=["Iteracións:", "Resultats:", "Errors:"]), "\n")
                #     return

                resultats['newton_cotes_composta'] = (newton_cotes_composta(f, a, b, m, inter), error_newton_cotes_composta(f, a, b, m, inter))

            case 'gauss_legendre': 
                resultats['gauss_legendre'] = (gauss_legendre(f, m), error_gauss_legendre(f, m))

            case 'gauss_txebyshew':
                resultats['gauss_txebyshew'] = (gauss_txebyshew(f, m), error_gauss_txebyshew(f, m))

            case _:
                pass

    if metodes != []:
        pretty = str(metodes).translate({ord(i):None for i in "[']"})
        if len(metodes) == 2:
            resultats['Diferència'] = (resultats[metodes[0]][0] - resultats[metodes[1]][0], resultats[metodes[0]][1] - resultats[metodes[1]][1])
        print(f"\nIntegrant {f} de {a} a {b} usant {pretty} s'ha obtingut:\n")
        print(tabulate(resultats, headers="keys"), "\n")

    return

if __name__ == '__main__':
    # CLI Commands
    parser = argparse.ArgumentParser(
        description="Métodes numerics d'integració",
        usage='./main.py funcio metode [options...]',
    )
    _ = parser.add_argument(
        'funcio',
        nargs= '?',
        default='x**2',
        help='Quina funció evaluar',
    )
    _ = parser.add_argument(
        'metodes',
        nargs= '*',
        help='Quin métode usar',
        choices=['trapezis', 'sympson', 'newton_cotes', 'newton_cotes_composta', 'gauss_legendre', 'gauss_txebyshew'],
    )
    _ = parser.add_argument(
        '-p',
        '--punts',
        default='10',
        type=int,
        help="Amb quants punts vols evaluar l'integral",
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

    args = parser.parse_args()
    main(**vars(args))
