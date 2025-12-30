def KelvinToFarenheit (k):
    assert (k>=0), "Inferior al zero absolut"
    return((k-273)*1.8)+32

try:
    k=float(input())
except ValueError:
    print("ERROR: Temperatura ha de ser un nombre")

try:
    f=KelvinToFarenheit(k)
    print(f"{k} graus Kelvin equivalen a {f} graus Fahrenheit")
except ValueError:
    print("ERROR: Operands han de ser nombres")
except AssertionError as m:
    print("Error:", m)
except NameError:
    print("")