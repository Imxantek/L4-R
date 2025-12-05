set.seed(123)

n_realizacji <- 100  
n_prob <- 10          
p_sukcesu <- 0.3      
surowe_losowania <- matrix(runif(n_realizacji * n_prob), nrow = n_realizacji, ncol = n_prob)
macierz_sukcesow <- surowe_losowania < p_sukcesu
wyniki_bin <- rowSums(macierz_sukcesow)
cat("z4\nRozkład Dwumianowy\n")
cat("Pierwsze 20 realizacji:", head(wyniki_bin, 20), "\n")
cat("Średnia z próby:", mean(wyniki_bin), "(Teoretyczna: n*p = 3)\n\n")

symuluj_pojedynczy_geom <- function(p) {
  liczba_prob <- 1
  
  while(runif(1) > p) {
    liczba_prob <- liczba_prob + 1
  }
  
  return(liczba_prob)
}
n_geom <- 50
p_geom <- 0.4
wyniki_geom <- replicate(n_geom, symuluj_pojedynczy_geom(p_geom))
cat("Rozkład Geometryczny\n")
cat("Wylosowane liczby prób do pierwszego sukcesu:\n")
print(wyniki_geom)
cat("Średnia z próby:", mean(wyniki_geom), "| Teoretyczna (1/0.4):", 1/0.4, "\n")