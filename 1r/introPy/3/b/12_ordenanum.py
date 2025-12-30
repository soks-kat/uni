# -*- coding: utf-8 -*-
"""
Created on Wed Sep 25 09:21:28 2024

@author: marin
"""

num1 = int(input())
num2 = int(input())
if num1 > num2:
    num1, num2 = num2, num1
print("El valor de num1 és", num1, "i el valor de num2 és", num2)