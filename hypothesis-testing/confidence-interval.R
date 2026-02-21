# Confidence Interval for a Mean

n <- 30 # numero osservazioni
xbar <- 200 # media
s <- 12 # sd

margin <- qt(0.975,df=n-1)*s/sqrt(n)

lowerinterval <- xbar - margin
lowerinterval 

upperinterval <- xbar + margin
upperinterval 
