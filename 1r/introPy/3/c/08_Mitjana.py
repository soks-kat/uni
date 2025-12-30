# -*- coding: utf-8 -*-
"""
Created on Mon Oct  7 11:44:50 2024

@author: marin
"""

def mitja():
    n=int(input())
    m=0
    i=0
    if n==0:
        return "Error: La seqüència és buida. No es pot calcular la mitjana."
    while n != 0:
        i+=1
        m=m+n
        n=int(input())
    return f"Mitjana dels nombres de la seqüència: {m/i}"

print(mitja())