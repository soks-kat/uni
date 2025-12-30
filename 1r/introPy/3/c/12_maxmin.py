# -*- coding: utf-8 -*-
"""
Created on Mon Oct  7 12:03:03 2024

@author: marin
"""

def maxmin():
    n=int(input())
    i=1
    ma=n
    mi=n
    if n < 0:
        return "No hi ha nombres a la seqüència." 
    while i < 10:
        n=int(input())
        if n < 0:
            return f"Màxim: {ma} - Mínim: {mi}"
        if n<mi:
            mi=n
        if n>ma:
            ma=n
        i+=1
    return f"Màxim: {ma} - Mínim: {mi}"

print(maxmin())