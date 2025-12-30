def mitj(fn):
    f=open(fn,'r')
    sum=0
    allNum=0
    allLines=f.readlines()
    for l in allLines:
        numLin=l.split()
        allNum+=len(numLin)
        for n in numLin:
            n=int(n)
            sum+=n
    return sum/allNum

try:
    fn=input()
    print("Mitjana:",mitj(fn))
except IOError:
    print("ERROR: Fitxer inexistent")
except ZeroDivisionError:
    print("ERROR: El fitxer no conté valors enters")
except ValueError:
    print("ERROR: Format de fitxer incorrecte")
except:
    print("ERROR: Error indeterminat")