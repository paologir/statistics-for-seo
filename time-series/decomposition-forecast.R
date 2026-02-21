# Carico le librerie
library(highcharter)
library(forecast)
library(ggplot2)

theme_set(theme_classic())

# Import your own data: a TSV with columns "data" and "utenti" (monthly organic sessions)
sitomese <- read.csv('data/website-monthly-organic-sessions.tsv', header = TRUE, sep = "\t")

# Converto i dati in una serie temporale
sitomese_ts <- ts(sitomese$utenti, start = c(2017,01), end = c(2019,12), frequency = 12)

# Disegno per mesi 
ggseasonplot(sitomese_ts, xlab="mesi",ylab="sessioni") + labs(title="Utenti organici per mese")

# scompongo i fattori
sitomese_ts_decom<-decompose(sitomese_ts)

# li rappresento graficamente
plot(sitomese_ts_decom)

# uso stl
sitomese_ts_stl<-stl(sitomese_ts,s.window = 7)
plot(sitomese_ts_stl)

# Calcolo Holt-Winters
forecast1 <- HoltWinters(sitomese_ts)

# Genero una previsione per i prossimi 12 mesi
hchart(forecast(forecast1, h = 12))