midpoint_comp <- function(f, a, b, n) {
  
  if (n <= 0 || n %% 1 != 0) {
    stop("n harus bilangan bulat positif.")
  }
  
  h <- (b - a) / n
  
  x_mid <- a + (seq_len(n) - 0.5) * h
  
  hasil <- h * sum(f(x_mid))
  
  return(hasil)
}
f <- function(x) x^2

midpoint_comp(f, 0, 2, 4)