# -*- coding: utf-8 -*-
"""
Created on Wed Oct  9 12:42:30 2024

@author: marin
"""

n_alumnes=int(input())
aprovats=[]
suspesos=[]

for i  in range(1, n_alumnes+1):
    niu=input()
    nota=float(input())
    if nota < 5:
        suspesos.append(niu)
    else:
        aprovats.append(niu)

print(f"Aprovats: {len(aprovats)} {aprovats}")
print(f"Suspesos: {len(suspesos)} {suspesos}")