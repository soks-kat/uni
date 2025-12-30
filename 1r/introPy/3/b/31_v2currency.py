# -*- coding: utf-8 -*-
"""
Created on Wed Oct  2 09:59:50 2024

@author: marin
"""

def message():
    m=float(input())
    print("1-Dòlars(USD)\n2-Lliures(GBP)\n3-Francs suïssos(CHF)\n4-Yens(JPY)")
    n=input()
    num_set = "1234"
    if n not in num_set:        
        return "Error: moneda no disponible"
    
    if n=='1':
        y=1.34*m
        u="USD"
    elif n=='2':
        y=0.83*m
        u="GBP"
    elif n=='3':
        y=1.23*m
        u="CHF"
    else:
        y=133.11*m
        u="JPY"
    return f"{m} euros són {y} {u}"

print(message())
