# -*- coding: utf-8 -*-
"""
Created on Tue Oct  8 11:33:15 2024

@author: marin
"""

n=int(input())
while n <= 0:
    print("Error: el valor ha de ser més gran que zero")
    n=int(input())
i=1
s=0
while i<=n:
    s+=i
    i+=1

print(f"El sumatori de {n}  és: {s}")