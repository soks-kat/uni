# -*- coding: utf-8 -*-
"""
Created on Wed Oct  2 10:32:05 2024

@author: marin
"""


t = input()
d = int(t[:2])
m = int(t[3:5])
y = int(t[6:])

def days(m,y):
    if m==2:
        if (y%4==0 and y%100!=0) or y%400==0:
            return 29
        else:
            return 28
    if m < 8:
        if m%2==0:
            return 30
        return 31
    if m%2==0:
        return 31
    return 30

cd=days(m,y)

def correct():
    if y < 0:
       return "Error: Any incorrecte"
    if 1 > m or m > 12:
       return "Error: Mes incorrecte"
    if 1 > d or d > cd:
       return "Error: Dia incorrecte"
    return f"{d:02}/{m:02}/{y:02}"

print(correct())
