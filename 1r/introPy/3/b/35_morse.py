# -*- coding: utf-8 -*-
"""
Created on Wed Oct  2 10:11:39 2024

@author: marin
"""
vocals_morse={
    'a':".-",
    'e':'.',
    'i':"..",
    'o':"---",
    'u':"..-",
    'A':".-",
    'E':'.',
    'I':"..",
    'O':"---",
    'U':"..-",}
def message():
    l = input()
    if l not in vocals_morse:
        return "Error: El caràcter introduït no és una vocal"
    
    return f"Vocal: {l}-Codi Morse: {vocals_morse[l]}"
    
    
print(message())
