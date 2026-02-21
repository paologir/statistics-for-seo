# Quanti utenti unici in totale hanno visitato il sito
# nel mese di settembre 2022
n <- 9723
# Quanti utenti hanno generato una conversione
k <- 49
# Quanti utenti NON hanno generato una conversione, quindi n-k
beta <- n - k
# Calcolo il tasso di conversione medio 
conv <- k / n

# Plotto la distribuzione beta della probabilità di conversione
xs <- seq(0.001,0.03,by=0.0001)
plot(xs, dbeta(xs, k, beta), type="l", lwd=3,
     ylab="densità",
     xlab="probabilità di conversione",
     main="PDF Beta")

# Calcolo l'intervallo di confidenza al 95%
ci <- qbeta(c(0.025, 0.975), k, beta)

cat("Tasso medio di conversione = ", round(conv * 100,2), "%\n")

cat("Intervallo di confidenza al 95%: [", round(ci[1] * 100, 2), "%, ", round(ci[2] * 100, 2), "%]\n")


beta99 <- qbeta(0.999, k, beta)
cat("Il 99% delle conversioni è inferiore a = ", round(beta99 * 100,2), "%\n")

