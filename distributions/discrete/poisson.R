# The Poisson distribution
# The Poisson distribution simulates a process where the outcome is a 
# number of occurrences per day/year/area/unit/etc. 

# The Poisson distribution has one parameter, the average number of events 
# per unit. In R you can simulate from a Poisson distribution using 
# rpois where lambda is the average number of occurrences:
  
# Simulate from a Poisson distribution and visualize the result
x <- rpois(n = 10000, lambda = 3)
hist(x)

# It's a cloudy day (lambda=11.5), and unfortunately, you won't break even unless 
# you sell 15 or more ice creams.

# Assuming the Poisson model is reasonable, use x to calculate the 
# probability that you'll break even.

# Simulate from a Poisson distribution and visualize the result
x <- rpois(n = 10000, lambda = 11.5)
hist(x)

# Calculate the probability of break-even
mean(x >=15)


# Clicks per day instead of clicks per ad

# When you put up a banner on your friend's site you got 19 clicks 
# in a day, how many daily clicks should you expect this banner 
# to generate on average?

# Change the model according to instructions
n_draws <- 100000
mean_clicks <- runif(n_draws, min = 0, max = 80)
n_visitors <- rpois(n = n_draws, mean_clicks)

prior <- data.frame(mean_clicks, n_visitors)
posterior <- prior[prior$n_visitors == 19, ]

# Visualize mean_clicks
hist(prior$mean_clicks)
hist(posterior$mean_clicks)
