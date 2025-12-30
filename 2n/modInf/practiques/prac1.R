cat("Ex 1\n")
no_trials <- 10
winner <- sample(x = 1:100, size = 5)

trial <- function() {
    bulletes <- sample(x = 1:100, size = 4)
    winners <- length(intersect(winner, bulletes))
    return(winners)
}

trials <- replicate(no_trials, trial())

cat("Al menys un guanyador:", sum(trials >= 1)/no_trials, "\n")
cat("Un guanyador:", sum(trials == 1)/no_trials, "\n")

cat("Una hipergeomètrica", 1-dhyper(0, 5, 95, 4), dhyper(1, 5, 95, 4), "\n")

cat("Ex 2\n")
cat("Al menys 25", 1-pbinom(24, 3500, 0.01), "\n")
cat("Al menys 25", dbinom(1, 10, 0.01), "\n")
cat("Al menys 25", dgeom(9, 0.01), "\n")

cat("Ex 3\n")
cat(pexp(5, 0.1), "\n")
cat(pexp(2, 0.1), "\n")

cat("Ex 4\n")
cat(pnorm(1.15, 1, 0.05), "\n")
cat(pnorm(1.15, 1, 0.05)-pnorm(0.95, 1, 0.05), "\n")
cat(qnorm(0.9, 1, 0.05), "\n")
