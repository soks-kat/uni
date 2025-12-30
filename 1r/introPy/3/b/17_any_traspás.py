# -*- coding: utf-8 -*-
"""
Created on Wed Sep 18 09:39:54 2024

@author: marin
"""

y=int(input())
if (y%4==0 and y%100!=0) or y%400==0:
    print("A l'any", y, "febrer té 29 dies")
else:
    print("A l'any", y, "febrer té 28 dies")