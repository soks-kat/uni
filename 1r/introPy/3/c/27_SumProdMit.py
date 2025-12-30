# -*- coding: utf-8 -*-
"""
Created on Tue Oct  8 12:37:28 2024

@author: marin
"""

lb=int(input())
ub=int(input())

ub+=1
n=0
s=0
p=1

if lb%2 != 0:
    lb+=1

for i in range (lb, ub,2):
    s+=i
    p*=i
    n+=1

m=s/n
print(f"Suma: {s} – Producte: {p} – Mitjana: {m}")