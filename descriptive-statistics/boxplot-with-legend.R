library(moments);
library(readr)

# Import your own data: a TSV file with columns "data" (date) and "utenti" (users)
# Example format:
#   data       utenti
#   20170101   245
#   20170102   312
sitogiorni <- read_delim("data/website-daily-users.tsv",
                         "\t", escape_double = FALSE, col_types = cols(data = col_date(format = "%Y%m%d")),
                         trim_ws = TRUE)

x=sitogiorni$utenti;

par(mfrow=c(1,2))

boxplot(x,main="Boxplot utenti",ylab="Utenti",col=gray(0.6));
testo=c("minimo","cardine inferiore","1° quartile","mediana","3° quartile","cardine superiore","valori anomali","massimo");
ascissetesto=rep(1.275,length(testo));
ordinatetesto=c(min(x),min(x)+200,quantile(x,c(0.25,0.50,0.75),names=FALSE),700,max(x)-10,max(x));
text(ascissetesto,ordinatetesto,testo,cex=0.7,font=4);

# notch=TRUE aggiunge intervallo di fiducia attorno alla mediana
boxplot(x,main="Boxplot utenti",ylab="Utenti",col=gray(0.6), notch = TRUE);
testo=c("minimo","cardine inferiore","1° quartile","mediana","3° quartile","cardine superiore","valori anomali","massimo");
ascissetesto=rep(1.275,length(testo));
ordinatetesto=c(min(x),min(x)+200,quantile(x,c(0.25,0.50,0.75),names=FALSE),700,max(x)-10,max(x));
text(ascissetesto,ordinatetesto,testo,cex=0.7,font=4);

par(mfrow=c(1,1))



mean(x)
median(x)
fivenum(x)
# indice di mediana assoluta deviazione
mad(x)

sd(x)


# calcolo l'indice di asimmetria per valutare se positiva o negativa e di quanto
asym1=(mean(x)-median(x))/sqrt(var(x));
asym1;

# calcolo l'indice di asimmetria Fisher
zetax=(x-mean(x))/sqrt(var(x));
skewx=mean(zetax^3);
skewx;

# questa e' invece la funzione equivalente fornita dal pacchetto moments
skewness(x);

# calcolo l'indice di curtosi. 3 = normale. <3 platicurtica, >3 leptocurtica
curtx=mean(zetax^4);
curtx;

# questa la funzione di curtosi fornita dal pacchetto moments
kurtosis(x);


# la distribuzione con i dati del dataset in esame presenta 
# una modestissima asimmetria positiva e una curtosi = 3 
# quindi una normale quasi perfetta

par(mfrow=c(1,2))

# istogramma con le frequenze in ordinata
hist(x, main="Istogramma utenti", xlab="utenti", ylab="frequenza");
abline(h=mean(x), col = "green", lty=8)

# disegno anche la curva di densità
plot(density(x), main="distribuzione")

# istogramma con la distribuzione delle frequenze in ordinata
# hist(x, main="Istogramma utenti", xlab="utenti", ylab="densita di frequenza", freq=FALSE);

par(mfrow=c(1,1))