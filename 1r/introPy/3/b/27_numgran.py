# -*- coding: utf-8 -*-
"""
Created on Wed Oct  2 09:17:06 2024

@author: marin
"""

a=int(input())
b=int(input())
c=int(input())
d=int(input())

if a<b:
    a,b=b,a
if a<c:
    a,c=c,a
if a<d:
    a,d=d,a

print(f"El número més gran de la sèrie és {a}. Comparacions:3")
