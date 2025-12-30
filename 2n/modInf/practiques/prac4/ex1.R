load("./malaria.Rda")
malariaH <- subset(malaria, Sexe == "H")
edat <- malariaH$Edat

alpha <- 0.05
n <- length(edat)
t_piv <- (mean(edat) - 18)/(sd(edat)/sqrt(n))

t <- qt(alpha, n-1)
pt <- pt(q=t_piv, df=n-1)

# t_interval <- t.test(edat, mu=18, alternative="less", conf.level = 0.95))
# t_interval

cat("Rebutjem la hipotesis nula en els dos metodes\n")
cat("1- L'estadistic", t_piv, "és més petit que el quartil de t", t,"per tant és rebutja la hipotesis nula\n")
cat("2- La probabilitat d'estar en el estadistic", t_piv, "és de", pt, "que és més petit que", alpha, "per tant és rebutja la hipotesis nula\n")
