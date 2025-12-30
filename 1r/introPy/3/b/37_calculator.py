# -*- coding: utf-8 -*-
"""
Created on Mon Oct  7 11:21:24 2024

@author: marin
"""

print("MENÚ\n1.- Suma\n2.- Resta\n3.- Producte\n4.- Divisió\n5.- Sortir\nSelecciona una de les opcions:")
o=float(input())

def operació():
    if o<1 or o>5:
        return "Error: Opció no vàlida"
    if o==5:
        return "Sortint de la calculadora..."
    
    a=float(input())
    b=float(input())
    
    if o==1:
        return f"{a} + {b} = {a+b}"
    if o==2:
        return f"{a} - {b} = {a-b}"
    if o==3:
        return f"{a} x {b} = {a*b}"
    if o==4:
        if b==0:
            return "Error: Divisió per zero"
        return f"{a} : {b} = {a/b}"
    
print(operació())