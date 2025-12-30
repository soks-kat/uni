# -*- coding: utf-8 -*-
"""
Created on Mon Oct  7 12:17:22 2024

@author: marin
"""

t = input()
h = int(t[:2])
m = int(t[3:5])
s = int(t[6:])
i=0
import time
while i<5:    
    time.sleep(1)
    i+=1
    s = s + 1
    if s >= 60:
        s = 0
        m = m + 1
        if m >= 60:
            m = 0
            h = h + 1
            if h == 24:
                h = 0
    print(f"{h:02}:{m:02}:{s:02}")
 