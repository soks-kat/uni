def fibonacci(n):
    if n<0:
        print("Error: El nombre no pot ser negatiu")
        n=int(input())
        fibonacci(n)
    if n==0:
        return "El terme 0 de la sèrie de Fibonacci és 0"
    if n==1:
        return "El terme 1 de la sèrie de Fibonacci és 1"
    an1=1
    an2=0
    for i in range (1,n):
        an=an1+an2
        an2=an1
        an1=an
    return f"El terme {n} de la sèrie de Fibonacci és {an}"

n=int(input())
print(fibonacci(n))