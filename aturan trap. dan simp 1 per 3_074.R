f <- function(x) exp(x)
exact <- exp(1) - 1

n_values <- c(2, 4, 6, 8, 10, 20)

comparison <- data.frame(
  n = n_values,
  Trapezoid = sapply(
    n_values, function(n) trapezoid_comp(f, 0, 1, n)
  ),
  Simpson = sapply(
    n_values, function(n) simpson13_comp(f, 0, 1, n)
  )
)

comparison$Error_T <- abs(comparison$Trapezoid - exact)
comparison$Error_S <- abs(comparison$Simpson - exact)

comparison