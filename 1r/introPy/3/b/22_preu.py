# -*- coding: utf-8 -*-
"""
Created on Mon Sep 30 12:14:14 2024

@author: marin
"""

nu=int(input())
pu=float(input())

p=nu*pu
p=p+p*0.07
if p>1000:
    p=p-p*0.1
elif p>500:
    p=p-p*0.05
print("L'import final de la compra són",p, "euros.")
        