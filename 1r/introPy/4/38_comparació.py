# -*- coding: utf-8 -*-
"""
Created on Wed Oct 16 10:29:15 2024

@author: marin
"""

l1=[]
for i in range (1,7):
    e=int(input())
    l1.append(e)
l2=[]
for i in range (1,7):
    e=int(input())
    l2.append(e)

def igual():
    for i in range (0,6):
        if l1[i] != l2[i]:
            return "DIFERENTS"
    return"IGUALS"

print(igual())