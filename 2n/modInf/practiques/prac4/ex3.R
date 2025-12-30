load("./dieta.Rda")

nom <- table(dieta$Dieta, dieta$Salut)

chisq.test(nom)
