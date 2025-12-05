set.seed(123)
u <- runif(200, min = 0, max = 1)
x_inversion <- 2 * sqrt(u)

hist(x_inversion, probability = TRUE, main = "Metoda Odwracania Dystrybuanty", 
     col = "lightblue", border = "white", breaks = 15)
curve(0.5 * x, add = TRUE, col = "red", lwd = 2) 

