library(datasets)
library(ggplot2)
str(infert)
# library(Hmisc)

print("Infertilitat\n")
table(infert$education)

describe(infert$education)
ggplot(data = infert, aes(x = education)) +
geom_bar(fill = "skyblue") +
labs(title = "Distribució del nivell d’educació", x = "Anys
d’educació", y = "Nombre de dones")

diagrama.sectors <- ggplot() +
geom_bar(data = infert, aes(x = "", fill = education)) +
coord_polar(theta = "y") + # Converteix el gràfic en un diagrama
de sectors

labs( title = "Distribució del nivell d’educació", fill = "Anys
d’educació") +
theme_void() # Elimina etiquetes i eixos

print(diagrama.sectors)

cat("paritat\n")
table(infert$parity)
mean.parity <- mean(infert$parity)
var.parity <- var(infert$parity)
desv.parity <- sd(infert$parity)
print(paste("Mitjana:", round(mean.parity, 2)))
print(paste("Desviació:", round(desv.parity, 2)))
describe(infert$parity)
library(ggplot2)
boxplot.parity <- ggplot(infert, aes(y = parity)) +
geom_boxplot(fill = l.lightblue", color = "black") +
labs( title = "Boxplot del nombre d’embarassos", y = "Nombre
d’embarassos") +
theme_minimal()
print(boxplot.parity)
histograma.parity <- ggplot(infert, aes(x = parity)) +
geom_histogram(binwidth = 1, fill = "skyblue", color = "black") +
labs( title = "Histograma del nombre d’embarassos", x = "Nombre
d’embarassos", y = "Freqüència") +
theme_minimal()
print(histograma.parity)

cat("edat\n")
library(ggplot2)
ggplot(infert, aes(x = education, y = age)) +
geom_boxplot() +
labs( title = "Relació entre edat i anys d’estudi", x = "Anys
d’estudi", y = "Edat")
