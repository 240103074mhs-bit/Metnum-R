# 1. Fungsi beda maju
forward_difference <- function(f, x, h) {
  (f(x + h) - f(x)) / h
}

# 2. Fungsi beda mundur
backward_difference <- function(f, x, h) {
  (f(x) - f(x - h)) / h
}

# 3. Fungsi beda pusat
central_difference <- function(f, x, h) {
  (f(x + h) - f(x - h)) / (2 * h)
}

# 4. Fungsi matematika
f <- function(x) {
  x^2
}

# 5. Nilai x dan turunan sebenarnya
x <- 2
actual <- 4

# 6. Nilai h
h_values <- c(0.5, 0.1, 0.05, 0.01, 0.001)

# 7. Menghitung hasil turunan numerik
results <- data.frame(
  h = h_values,
  
  forward = sapply(
    h_values,
    function(h) forward_difference(f, x, h)
  ),
  
  backward = sapply(
    h_values,
    function(h) backward_difference(f, x, h)
  ),
  
  central = sapply(
    h_values,
    function(h) central_difference(f, x, h)
  )
)

# 8. Menampilkan hasil
print(results)