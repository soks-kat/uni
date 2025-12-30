gc()
library(datasets)
data("mtcars")

dades <- as.numeric(mtcars$mpg)
typeof(dades)
dades
m<-mean(data, na.rm = TRUE)
# sd(data)
#
# gamma <- 0.95
# alpha <- 1-gamma
# n <- length(dades)
#
# qt(1-alpha/2, df = n-1typeof(dades))
