# -*- coding: utf-8 -*-
"""
Created on Mon Oct  7 11:21:24 2024

@author: marin
"""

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

v= False
# print("MENÚ\n1.- Suma\n2.- Resta\n3.- Producte\n4.- Divisió\n5.- Sortir\nSelecciona una de les opcions:")
o=int(input())
if o == 5:
    print("Vols operar amb uns altres operands? (S/-)")
    o=input()
    if o == 'S':
        o=int(input())
        a=float(input())
        b=float(input())
        print(operacióinp(o,a,b))
    else:
        v = True
else:
    a=float(input())
    b=float(input())
    print(operacióinp(o,a,b))


while v == False:
    #print("MENÚ\n1.- Suma\n2.- Resta\n3.- Producte\n4.- Divisió\n5.- Sortir\nSelecciona una de les opcions:")
    o=int(input())
    if o == 5:
        print("Vols operar amb uns altres operands? (S/-)")
        o=input()
        if o == 'S':
            o=int(input())
            a=float(input())
            b=float(input())
            print(operacióinp(o,a,b))
        else:
            v = True
    else:
        print(operacióinp(o,a,b))