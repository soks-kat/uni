n <- 5
p <- 0.3

mostres <- expand.grid(rep(list(0:1), n))
mitjanes <- rowMeans(mostres)
exits <- rowSums(mostres)
probabilitats <- p^exits * (1-p)^(n-exits)

esperanca <- sum(mitjanes * probabilitats)
segon_mom <- sum(mitjanes * mitjanes * probabilitats)
var <- segon_mom - esperanca^2
# p_hat <- exits/n

data.frame(
    mostres,
    exits,
    probabilitats,
    mitjanes
    # p_hat
)
cat("\n======Exercici 1======\n")
cat("Esperança: ", esperanca, "Probabilitat: ", p, "\n")
cat("Variança: ", var,"\n")


cat("\n======Exercici 2======\n")
r <- 5000
v <- c(5, 30, 100, 1000)

mu <- 0
sigma <- 1

for (n in v) {
    norms <- replicate(r, mean(rnorm(n, mean = mu, sd = sigma)))
    binoms <- replicate(r, mean(rbinom(n, size = 1, prob = p)))
    esperanca_norms <- mean(norms)
    cat("Per n =", n, "\n")
    cat("Normal:\n")
    cat("Esperança:", esperanca_norms)
    varianca_norms <- var(norms)
    cat("\t Variança:", varianca_norms, "\n")
    cat("Binomial:\n")
    esperanca_binom <- mean(binoms)
    cat("Esperança:", esperanca_binom)
    varianca_binom <- var(binoms)
    cat("\t Variança:", varianca_binom, "\n")
}
