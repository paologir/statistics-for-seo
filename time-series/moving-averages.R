library(forecast)


# Import your own data: a TSV with columns "data" (date) and "sessioni" (sessions)
sitostorico <- read.csv('data/website-daily-sessions.tsv', header = TRUE, sep = "\t")

# Converto i dati in una serie temporale
sitostorico_ts <- ts(sitostorico$sessioni, start = c(2016,07,26), end = c(2019,12,27), frequency = 365)
sitostorico_ts


sitostorico.filt<-ma(sitostorico_ts,order=14)
plot(sitostorico.filt,col="red", , type="l", main="Medie mobili", xlab="data", ylab="sessioni")

sitostorico.filt<-ma(sitostorico_ts,order=30)
lines(sitostorico.filt,col="green", type="l")

sitostorico.filt<-ma(sitostorico_ts,order=90)
lines(sitostorico.filt,col="black", type="l")