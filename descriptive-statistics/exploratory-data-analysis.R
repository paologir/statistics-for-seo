# Exploratory Data Analysis (EDA) with R
# Demonstrates: outlier detection (Tukey method), summary statistics, visualization

library(ggplot2)

# Outlier removal by the Tukey rules: quartiles +/- 1.5 IQR
# Adapted from Klodian Dhana (2017)
outlierKD <- function(dt, var) {
  var_name <- eval(substitute(var),eval(dt))
  tot <- sum(!is.na(var_name))
  na1 <- sum(is.na(var_name))
  m1 <- mean(var_name, na.rm = T)
  par(mfrow=c(2, 2), oma=c(0,0,3,0))
  boxplot(var_name, main="With outliers")
  hist(var_name, main="With outliers", xlab=NA, ylab=NA)
  outlier <- boxplot.stats(var_name)$out
  mo <- mean(outlier)
  var_name <- ifelse(var_name %in% outlier, NA, var_name)
  boxplot(var_name, main="Without outliers")
  hist(var_name, main="Without outliers", xlab=NA, ylab=NA)
  title("Outlier Check", outer=TRUE)
  na2 <- sum(is.na(var_name))
  message("Outliers identified: ", na2 - na1, " from ", tot, " observations")
  message("Proportion (%) of outliers: ", (na2 - na1) / tot*100)
  message("Mean of the outliers: ", mo)
  m2 <- mean(var_name, na.rm = T)
  message("Mean without removing outliers: ", m1)
  message("Mean if we remove outliers: ", m2)
}

# --- Example with built-in dataset ---
# Using the 'airquality' dataset (built into R)
data(airquality)

# Summary statistics
summary(airquality)

# Check for outliers in Ozone measurements
outlierKD(airquality, Ozone)

# Basic EDA visualizations
par(mfrow=c(2, 2))
hist(airquality$Ozone, main="Ozone distribution", xlab="Ozone (ppb)")
boxplot(airquality$Ozone, main="Ozone boxplot")
hist(airquality$Temp, main="Temperature distribution", xlab="Temperature (F)")
boxplot(airquality$Temp, main="Temperature boxplot")
par(mfrow=c(1, 1))

# Correlation between variables
cor(airquality[,1:4], use="complete.obs")

# Scatter plot with trend line
ggplot(airquality, aes(x=Temp, y=Ozone)) +
  geom_point(alpha=0.6) +
  geom_smooth(method="loess", color="blue") +
  labs(title="Ozone vs Temperature", x="Temperature (F)", y="Ozone (ppb)") +
  theme_classic()
