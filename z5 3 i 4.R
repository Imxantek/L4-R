metoda_odrzucania <- function(n_oczekiwane) {
  zaakceptowane <- numeric(n_oczekiwane) 
  licznik <- 0
  while(licznik < n_oczekiwane) {
    x_cand <- runif(1, min = 0, max = 2)
    y_test <- runif(1, min = 0, max = 1)
    if (y_test <= 0.5 * x_cand) {
      licznik <- licznik + 1
      zaakceptowane[licznik] <- x_cand
    }
  }
  return(zaakceptowane)
}
x_rejection <- metoda_odrzucania(200)
hist(x_rejection, probability = TRUE, main = "Metoda Przyjęcia i Odrzucenia", 
     col = "lightgreen", border = "white", breaks = 15)
curve(0.5 * x, add = TRUE, col = "blue", lwd = 2) 