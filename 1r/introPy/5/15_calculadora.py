# -*- coding: utf-8 -*-
"""
Created on Mon Oct  7 11:21:24 2024

@author: marin
"""
#es literalment el mateix que el exercici 3c17
def operacióinp(o,a,b):
    if o<1 or o>5:
        return "Error: Opció no vàlida"
    if o==5:
        return "Vols operar amb uns altres operands? (S/-)"    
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

v=0
#print("MENÚ\n1.- Suma\n2.- Resta\n3.- Producte\n4.- Divisió\n5.- Sortir\nSelecciona una de les opcions:")
a=float(input())
b=float(input())
o=float(input())
if o == 5:
    print("Vols operar amb uns altres operands? (S/-)")
    o=input()
    if o == 'S':
        a=float(input())
        b=float(input())
        o=float(input())        
        print(operacióinp(o,a,b))
    else:
        v = 2
else:
    print(operacióinp(o,a,b))


while v < 2:
    #print("MENÚ\n1.- Suma\n2.- Resta\n3.- Producte\n4.- Divisió\n5.- Sortir\nSelecciona una de les opcions:")
    o=float(input())
    if o == 5:
        print("Vols operar amb uns altres operands? (S/-)")
        o=input()
        if o == 'S':
            a=float(input())
            b=float(input())
            o=float(input())
            print(operacióinp(o,a,b))
        else:
            v = 2
    else:
        print(operacióinp(o,a,b))