# -*- coding: utf-8 -*-
"""
Created on Wed Sep 18 10:40:25 2024

@author: marin
"""

x = int(input())
y = int(input())
z = int(input())

if (x<7) and ((y>z) or (7>z)):
    A=True
else:
    A=False
if ((x==99) and (y<-5)) and ((z>=100) or (z<6)):
    B=True
else:
    B=False
if ((9>=x) and (13<y)) or (-36>=z):
    C=True
else:
    C=False

print("Resultat de les expressions:", A, B, C)