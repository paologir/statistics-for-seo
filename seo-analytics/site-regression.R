# Website Traffic Regression Analysis
# Demonstrates: linear regression on web analytics data
# Replace data source with your own Google Analytics or similar data

library(ggplot2)

# --- Example with simulated web analytics data ---
# Simulating 365 days of website traffic data
set.seed(42)
days <- 1:365
trend <- 50 + 0.3 * days                          # upward trend
seasonal <- 20 * sin(2 * pi * days / 7)           # weekly seasonality
noise <- rnorm(365, mean = 0, sd = 15)            # random noise

sessions <- round(pmax(trend + seasonal + noise, 0))

web_data <- data.frame(
  day = days,
  sessions = sessions,
  weekday = factor(rep(c("Mon","Tue","Wed","Thu","Fri","Sat","Sun"), length.out=365),
                   levels=c("Mon","Tue","Wed","Thu","Fri","Sat","Sun"))
)

# Linear regression: sessions ~ day (trend)
model_trend <- lm(sessions ~ day, data = web_data)
summary(model_trend)

# Multiple regression: sessions ~ day + weekday
model_full <- lm(sessions ~ day + weekday, data = web_data)
summary(model_full)

# Compare models
anova(model_trend, model_full)

# Visualization
ggplot(web_data, aes(x = day, y = sessions)) +
  geom_point(alpha = 0.3, size = 1) +
  geom_smooth(method = "lm", color = "red", se = TRUE) +
  labs(title = "Website Sessions Over Time",
       x = "Day", y = "Sessions") +
  theme_classic()

# Sessions by weekday
ggplot(web_data, aes(x = weekday, y = sessions, fill = weekday)) +
  geom_boxplot() +
  labs(title = "Sessions by Day of Week",
       x = "Weekday", y = "Sessions") +
  theme_classic() +
  theme(legend.position = "none")
