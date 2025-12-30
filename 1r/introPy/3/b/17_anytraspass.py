# -*- coding: utf-8 -*-
"""
Created on Wed Sep 25 09:44:21 2024

@author: marin
"""

year = int(input())
if (year%4==0 and year%100!=0) or year%400==0:
    dies = 29
else:
    dies = 28
print("A l'any", year, "febrer té", dies, "dies")