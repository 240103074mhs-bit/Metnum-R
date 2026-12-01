f <- function(x) exp(-x^2)

trap <- trapezoid_comp(f, 0, 1, 20)
simp <- simpson13_comp(f, 0, 1, 20)
adaptive <- integrate(f, 0, 1)

data.frame(
  Method = c("Trapesium", "Simpson 1/3", "integrate()"),
  Approximation = c(trap, simp, adaptive$value),
  Error_estimate = c(NA, NA, adaptive$abs.error)
)