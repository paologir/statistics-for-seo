# Create a sequence of 100 equally spaced numbers between -4 and 4
x <- seq(-4, 4, length=100)

# create a vector of values that shows the height of the probability distribution
# for each value in x
y <- dnorm(x)

# plot x and y as a scatterplot with connected lines (type = "l") and add
# an x-axis with custom labels
plot(x,y, type = "l", lwd = 2, axes = TRUE, xlab = "values", ylab = "prob", main = "Distribuzione Normale")
axis(1, at = -4:4, labels = c("-4s","-3s", "-2s", "-1s", "mean", "1s", "2s", "3s","4s"))
