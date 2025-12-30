# -*- coding: utf-8 -*-
"""
Created on Wed Oct 16 10:20:09 2024

@author: marin
"""

l=[]
for i in range (1,11):
    e=float(input())
    l.append(e)

def posició():
    s=0
    i=1
    for c in l:
        s+=c
        if s > 25:
            return f"A la posició {i} la suma acumulada és superior a 25"
        i+=1
    return "La suma acumulada de la llista és inferior o igual a 25"

print(posició())