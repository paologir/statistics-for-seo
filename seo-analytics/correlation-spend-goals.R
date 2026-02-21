library(readr)

# Import your own data: a TSV with columns "data", "spesa" (ad spend), "obiettivi" (goals)
sitomesi <- read_delim("data/ad-spend-goals.tsv",
                                  "\t", escape_double = FALSE, col_types = cols(data = col_date(format = "%Y%m%d")),
                                  trim_ws = TRUE)

plot(sitomesi$spesa,sitomesi$obiettivi, xlab="spesa ads", ylab="obiettivi", main="Scatterplot spesa ads - obiettivi")

cor.test(sitomesi$spesa,sitomesi$obiettivi)

# Add fit lines
plot(sitomesi$spesa,sitomesi$obiettivi, xlab="spesa ads", ylab="obiettivi", main="Scatterplot spesa ads - obiettivi")

lines(lowess(sitomesi$spesa,sitomesi$obiettivi), col="blue") # lowess line (x,y)