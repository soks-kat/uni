# -*- coding: utf-8 -*-
"""
Created on Wed Sep 25 10:51:04 2024

@author: marin
"""

h = 0
m = 0
s = 0
t = input()
h = int(t[:2])
m = int(t[3:5])
s = int(t[6:])

s+=1
if s >= 60:
    s = 0
    m = m + 1
    if m >= 60:
        m = 0
        h = h + 1
        if h == 24:
            h = 0
print(f"{h:02}:{m:02}:{s:02}")