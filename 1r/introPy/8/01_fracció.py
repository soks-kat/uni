def lcm(a,b):
    for i in range(min(a,b), (a*b+1)):
        if i%a==0 and i%b==0:
            return i
class Fraccio:
    def __init__(self,num,den):
        self.num=num
        self.den=den
    
    def __str__(self):
        return f"{self.num}/{self.den}"
    
    def __add__(self,other):
        d=lcm(self.den,other.den)
        n=(self.num*d)//self.den+(other.num*d)//other.den
        return Fraccio(n,d)

    def __sub__(self,other):
        d=lcm(self.den,other.den)
        n=(self.num*d)//self.den-(other.num*d)//other.den
        return Fraccio(n,d)
    
    def frac2float(self):
        return self.num/self.den
    
    def inv(self):
        return Fraccio(self.den,self.num)

f1=Fraccio(3,6)
f2=Fraccio(2,4)
