# -*- coding: utf-8 -*-
"""
Created on Tue Oct  8 11:17:42 2024

@author: marin
"""

def prime():
    primes = [2,3,5,7,11,13,17,19,23,29,31,37,41,43,47,53,59,61,67,71,73,79,83,89,97,]
    n=int(input())
    if n in primes:
        return "PRIMER"
    for b in primes:
        p=n%b
        if p == 0:
            return "NO PRIMER"
    return "PRIMER"

print (prime())