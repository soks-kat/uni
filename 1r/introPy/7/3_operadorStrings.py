def strings(txt,c):
    assert c in "&#*", "Operació no definida"
    if c=='&':
        return float(txt)
    if c=='#':
        pos=int(input())
        return txt[pos]
    if c=='*':
        num=int(input())
        return txt*num

try:
    txt=input()
    c=input()
    print("Resultat de l'operació:",strings(txt,c))
except ValueError:
    if c=='&':
        print("ERROR: La cadena no conté un número")
    
    if c=='#':
        print("ERROR: Valor no enter en l'índex")
    if c=='*':
        print("ERROR: Valor no enter en el nombre de repeticions")
except IndexError:
    print("ERROR: Intent d'accés a fora de la cadena")
except AssertionError as m:
    print("ERROR:",m)