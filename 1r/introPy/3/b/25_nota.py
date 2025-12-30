# -*- coding: utf-8 -*-
"""
Created on Mon Sep 30 12:21:53 2024

@author: marin
"""

t=float(input())
s=float(input())
p=float(input())
n=0.4*t+0.3*s+0.3*p
if n<5:
    x="SUSPÈS"
elif n<7:
    x="APROVAT"
elif n<9:
    x="NOTABLE"
elif n<10:
    x="EXEL·LENT"
else:
        x="MATRÍCULA D'HONOR"
print("La nota final és",n, "-",x)