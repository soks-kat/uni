n1=input()   
o=input()
n2=input()

ao=o
if o==':':
    ao='/'
if o=='%':
    ao='p'

try:
    print(float(n1),o,float(n2),'=',float(eval(n1+ao+n2)))
except SyntaxError:
    print("ERROR: Operació no definida")
except ZeroDivisionError:
    print("ERROR: Divisió per zero")
except ValueError:
    print("ERROR: Operands han de ser nombres")
except NameError:
    print("ERROR: Operands han de ser nombres")