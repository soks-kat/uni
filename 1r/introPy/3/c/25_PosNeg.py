# -*- coding: utf-8 -*-
"""
Created on Tue Oct  8 12:27:30 2024

@author: marin
"""
pos=0
neg=0
for i in range (1, 6):
    n=int(input())
    if n < 0:
        neg+=1
    if n > 0:
        pos+=1

print(f"Positius: {pos} – Negatius: {neg}")