z_score <- function(mean, value, sd) {
  (value - mean) / sd
}

valorez <- z_score(20.6, 18, 1.62)

print(valorez)
print(paste("Valore pnorm:", round(pnorm(valorez) * 100, 2), "%"))


