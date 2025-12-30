# -*- coding: utf-8 -*-
"""
Created on Tue Oct  8 12:19:20 2024

@author: marin
"""

n=int(input())
n+=1
str=""
for i in range (0, n):
    p=pow(2, i)
    str=str + f"{p} "
print(str)