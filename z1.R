set.seed(123)

n_unif <- 5000
dane_unif <- runif(n_unif, min = 0, max = 1)


n_norm <- 3000
dane_norm <- rnorm(n_norm, mean = 100, sd = 15)

par(mfrow = c(1, 2))
hist(dane_unif, 
     probability = TRUE, # <- tutaj true zeby byla gestosc a nie liczebnosc 
     main = "Rozkład Jednostajny [0,1]", 
     xlab = "Wartość", 
     col = "blue", 
     border = "white")


kde_uniform <- density(dane_unif)   # <- estymator jądrowy
# (metoda służąca do szacowania gestosci rozkladu zmiennej losowej na podstawie jej próby) 
lines(kde_uniform, col = "red", lwd = 2)

hist(dane_norm, 
     probability = TRUE, 
     main = "Rozkład Normalny N(100, 15)", 
     xlab = "Wartość", 
     col = "green", 
     border = "white")
kde_normal <- density(dane_norm)
lines(kde_normal, col = "blue", lwd = 2)
par(mfrow = c(1, 1))