# -*- coding: utf-8 -*-
"""
Created on Wed Oct 16 10:35:53 2024

@author: marin
"""

txt=input()

def igual():
    for i in range (0,len(txt)):
        if txt[i] != txt[len(txt)-i-1]:
            return "La cadena NO és palíndrom."
    return"La cadena és palíndrom."

print(igual())