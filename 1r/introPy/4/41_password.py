# -*- coding: utf-8 -*-
"""
Created on Wed Oct 23 09:29:05 2024

@author: marin
"""

txt=input()
def correcte():
    #longitud minima
    if len(txt)<8:
        return "Error: Contrasenya no vàlida."
    
    #majuscula
    maj=False
    for c in txt:
        if c.isupper():
            maj=True
    if not maj:
        return "Error: Contrasenya no vàlida."
    
    #minuscula
    minu=False
    for c in txt:
        if c.islower():
            minu=True
    if not minu:
        return "Error: Contrasenya no vàlida."
    
    #2 digits
    n=0
    for c in txt:
        if c.isdigit():
            n+=1
    if n<2:
        return "Error: Contrasenya no vàlida."
    
    #charachter especial
    special="$&*€_@#"
    s=False
    for c in txt:
        if c in special:
            s=True
    if not s:
        return "Error: Contrasenya no vàlida."
    
    #repeteix contasenya
    txt2=input()
    if txt == txt2:
        return "Contrasenya correcta."
    return "Error: Les dues contrasenyes no són iguals."

print(correcte())