plot(comparison$n, comparison$Error_T,
     type = "b", log = "y",
     xlab = "Jumlah subinterval (n)",
     ylab = "Galat absolut",
     main = "Perbandingan galat integrasi")

lines(comparison$n, comparison$Error_S,
      type = "b", lty = 2)

legend("topright",
       legend = c("Trapesium", "Simpson 1/3"),
       lty = c(1, 2), pch = 1)