# -*- coding: utf-8 -*-
"""
Created on Wed Oct 16 10:10:00 2024

@author: marin
"""

l=[]
for i in range (1,11):
    e=int(input())
    l.append(e)

def en_ordre():
    cprev=l[0]
    for c in l:
        if c < cprev:
            return "La llista no està ordenada."
        cprev=c
    return "La llista està ordenada."

print(en_ordre())