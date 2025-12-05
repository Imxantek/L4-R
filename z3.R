set.seed(123)
n <- 1000
u <- runif(n)
x <- numeric(n)
# od najbardziej do najmniej prawdopodobnego
x[u < 0.50] <- 2
x[u >= 0.50 & u < 0.75] <- 1
x[u >= 0.75 & u < 0.90] <- 0
x[u >= 0.90] <- 3
cat("Pierwsze 20 wylosowanych liczb:\n")
print(head(x, 20))
cat("\nRozkład otrzymanych liczebności:\n")
print(table(x))
cat("\nOtrzymane proporcje:\n")
print(prop.table(table(x)))