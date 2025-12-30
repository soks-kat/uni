load("./malaria.Rda")

edat_H <- malaria$Edat[malaria$Sexe == "H"]
edat_D <- malaria$Edat[malaria$Sexe == "D"]

var.test(malaria$Edat~malaria$Sexe,ratio=1,alternative="two.sided")
cat("1 està en el interval de confiança per tant no rebutjem la hipotesis nula de que les variançes són iguals\n")

mean_H <- mean(edat_H)
mean_D <- mean(edat_D)

cat("la mitjana per homes és:", mean_H,"\n")
cat("la mitjana per dones és:", mean_D,"\n")

S_H <- sd(edat_H)
S_D <- sd(edat_D)
n_H <- length(edat_H)
n_D <- length(edat_D)

S <- ((n_H-1))
t_est <- (mean_H-mean_D)/sqrt()
