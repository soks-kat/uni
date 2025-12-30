# -*- coding: utf-8 -*-
"""
Created on Wed Oct  2 09:29:55 2024

@author: marin
"""

def message():
    m=int(input())
    print("1-Dòlars(USD)\n2-Lliures(GBP)\n3-Francs suïssos(CHF)\n4-Yens(JPY)")
    match int(input()):
        case 1:
            y=1.34*m
            u="USD"
        case 2:
            y=0.83*m
            u="GBP"
        case 3:
            y=1.23*m
            u="CHF"
        case 4:
            y=133.11*m
            u="JPY"
        case _:
            return "Error: moneda no disponible"
    return f"{m} euros són {y} {u}"

print(message())
