# -*- coding: utf-8 -*-
"""
Created on Mon Sep 30 12:05:19 2024

@author: marin
"""

y=int(input())
age=2024-y

if age<18:
    print("Tens", age,  "anys i ets menor d'edat.")
    if age<=12:
        print("Encara no has acabat primària.")
    else:
        print("Has acabat primària.")
else:
    print("Tens", age,  "anys i ets major d'edat.")
    if age<67:
        print("Estàs en edat de treballar.")
    else:
        print("Estàs en edat de jubilació.")
