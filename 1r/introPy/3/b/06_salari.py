# -*- coding: utf-8 -*-
"""
Created on Mon Sep 30 11:48:17 2024

@author: marin
"""

sb=float(input())
a=int(input())

if a<3:
    i=sb*0.01
elif 3<=a<=5:
    i=sb*0.02
else:
    i=sb*0.035

sb+=i
print("El salari final és:",sb)
    