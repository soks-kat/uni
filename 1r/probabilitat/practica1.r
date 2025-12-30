print("Ex 1")
a <- c(1,0,-3,12)
b <- c(1,-1,3,4)

c <- 4*a - 2*b
d <- a*b

print(c)
print(d)

print("Ex 2")
print("a)")
A <- matrix(data=c(1,0,2,2,-1,3), nrow=2, ncol=3, byrow=TRUE)
B <- matrix(data=c(0,1,2,-1,3,1), nrow=2, ncol=3, byrow=TRUE)

C <- A-B
D <- 4*A
E <- A %*% t(B)

print(C)
print(D)
print(E)

print("b)")
F <- matrix(data=c(1,5,2,-1), nrow=2, ncol=2, byrow=TRUE)
G <- solve(F)
print(G)

print("c)")
producte <- t(as.matrix(a)) %*% as.matrix(b)
print(producte)

print("Ex 3")
variacions <- function(n, m) {
    prod(choose(m, n), factorial(n))
}
print(variacions(10,365))

print("Ex 4")
M <- 50
n <- 50
m <- 3

pn <- function(N) {
    choose(M, m) * choose(N-M, n-m)/choose(N, n)
}

N <- 100:2000
# plot(N, pn(N), type="l")
pns <- pn(N)
print(N[which.max(pns)])

print("Ex 5")
urna <- c(1,2,3,4,5,6,-1,-2,-3)
CP <- combn(urna,2)

cases <- CP[1,] * CP [2,]

favorables <- 0

for (case in cases) {
    if (case > 0) {
        favorables <- favorables + 1
    }
}

print(favorables/ncol(CP))
